#!/bin/bash

# Commit hash of the subiquity submodule in the source tree from which ubuntu-bootstrap is built
SUBIQUITY_COMMIT=$(git cat-file -p $(yq -r '.parts["ubuntu-bootstrap"]["source-commit"]' snap/snapcraft.yaml):packages/subiquity_client | awk '$4 == "subiquity" {print $3}')

has_mismatch=false
for part in curtin probert; do
    # Commit hash of the respective part in subiquity's snapcraft.yaml
    part_commit=$(curl -sL https://github.com/canonical/subiquity/raw/$SUBIQUITY_COMMIT/snapcraft.yaml | yq -r ".parts[\"$part\"][\"source-commit\"]")

    # Commit hash of the respective part in the local snapcraft.yaml
    local_commit=$(yq -r ".parts[\"$part\"][\"source-commit\"]" snap/snapcraft.yaml)

    if [ "$part_commit" != "$local_commit" ]; then
        echo "Commit mismatch for $part: $part_commit (upstream) != $local_commit (local)"
        has_mismatch=true
    fi
done

if [ "$has_mismatch" = true ]; then
    echo "Commit mismatch detected. Please update the dependency commit hashes in snap/snapcraft.yaml"
    exit 1
fi

BOOTSTRAP_PARTS_OUTPUT="bootstrap_parts.txt"
SUBIQUITY_PARTS_OUTPUT="subiquity_parts.txt"

yq -r '.parts["subiquitydeps"]["stage-packages"]' snap/snapcraft.yaml > $BOOTSTRAP_PARTS_OUTPUT
curl -sL https://github.com/canonical/subiquity/raw/$SUBIQUITY_COMMIT/snapcraft.yaml | yq -r '.parts["subiquity"]["stage-packages"]' > $SUBIQUITY_PARTS_OUTPUT

DEP_DIFF=$(diff bootstrap_parts.txt subiquity_parts.txt --unified)

rm $BOOTSTRAP_PARTS_OUTPUT
rm $SUBIQUITY_PARTS_OUTPUT

if [[ -n "$DEP_DIFF" ]]; then
    echo "Difference in stage-packages detected:"
    printf "%s\n\n" "$DEP_DIFF"
    echo "Please update parts.subiquitydeps.stage-packages in snap/snapcraft.yaml"
    exit 1
fi

# Ensure the Python interpreter used by the subiquity-server launcher matches
# the one shipped in the snap. This catches base/Python bumps that update
# snapcraft.yaml but forget the launcher wrapper.
LAUNCHER_VERSIONS=$(grep -v '^[[:space:]]*#' snap/local/subiquity-server | grep -oE 'python3\.[0-9]+' | sort -u)
if [ -z "$LAUNCHER_VERSIONS" ] || [ "$(printf '%s\n' "$LAUNCHER_VERSIONS" | wc -l)" -ne 1 ]; then
    echo "Expected exactly one Python version in snap/local/subiquity-server, found: ${LAUNCHER_VERSIONS:-none}"
    exit 1
fi
LAUNCHER_PYTHON=$LAUNCHER_VERSIONS

SNAP_VERSIONS=$(grep -v '^[[:space:]]*#' snap/snapcraft.yaml | grep -oE 'python3\.[0-9]+' | sort -u)
if [ "$SNAP_VERSIONS" != "$LAUNCHER_PYTHON" ]; then
    echo "Python version mismatch: snap/local/subiquity-server uses ${LAUNCHER_PYTHON}, snapcraft.yaml uses ${SNAP_VERSIONS:-none}"
    exit 1
fi

if ! grep -Fqx "export PYTHON=\$SNAP/usr/bin/${LAUNCHER_PYTHON}" snap/local/subiquity-server; then
    echo "snap/local/subiquity-server does not export PYTHON=\$SNAP/usr/bin/${LAUNCHER_PYTHON}"
    exit 1
fi

if ! grep -Fq "\$SNAP/lib/${LAUNCHER_PYTHON}/site-packages" snap/local/subiquity-server; then
    echo "snap/local/subiquity-server does not reference \$SNAP/lib/${LAUNCHER_PYTHON}/site-packages"
    exit 1
fi

if ! grep -v '^[[:space:]]*#' snap/snapcraft.yaml | grep -Fq "\$SNAP/usr/bin/${LAUNCHER_PYTHON}"; then
    echo "snapcraft.yaml does not use \$SNAP/usr/bin/${LAUNCHER_PYTHON}"
    exit 1
fi

for pkg in "${LAUNCHER_PYTHON}-minimal" "lib${LAUNCHER_PYTHON}-minimal"; do
    if ! grep -v '^[[:space:]]*#' snap/snapcraft.yaml | grep -Fq -- "- ${pkg}"; then
        echo "Missing stage package ${pkg} in snap/snapcraft.yaml"
        exit 1
    fi
done

echo "Launcher Python check passed."


echo "Dependency check passed."

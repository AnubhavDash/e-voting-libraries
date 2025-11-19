#!/bin/bash
#
# (c) Copyright 2025 Swiss Post Ltd.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#    http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#
set -e


hash_filename="$1_$2_checksum.md"
hash_path="$3/reproducible-build"
version=$2

write_checksum() {
    local file="$1"
    local filename=$(basename "$file")
    local checksum=$(sha256sum "$file" | awk '{print $1}')
    echo "| **$filename** | $version | $checksum |" >> "$hash_path/$hash_filename"
}

mkdir -p "$hash_path"

cat > "$hash_path/$hash_filename" << 'EOF'
| Artefact | Version | Checksum |
|----------|---------|----------|
EOF

# Modules to process
modules=(
  e-voting-libraries-architecture
  e-voting-libraries-direct-trust
  e-voting-libraries-domain
  e-voting-libraries-multitenancy
  e-voting-libraries-protocol-algorithms
  e-voting-libraries-xml
  e-voting-libraries-ui
  e-voting-libraries-toolbox
)

# Loop through modules
for module in "${modules[@]}"; do
    target="../$module/target"
    [[ -d "$target" ]] || continue

    # Determine extension (.jar or .zip)
    ext="jar"
    [[ "$module" == "e-voting-libraries-ui" ]] && ext="zip"

    # Find main artefacts (exclude sources and javadoc)
    while IFS= read -r file; do
        write_checksum "$file"
    done < <(find "$target" -type f -name "*.${ext}" \
        ! -name "*-sources.${ext}" \
        ! -name "*-javadoc.${ext}")
done

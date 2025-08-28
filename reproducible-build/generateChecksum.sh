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

for file in ../e-voting-libraries-architecture/target/e-voting-libraries-architecture-*.jar; do
    [[ -f "$file" ]] && write_checksum "$file"
done

for file in ../e-voting-libraries-direct-trust/target/e-voting-libraries-direct-trust-*.jar; do
    [[ -f "$file" ]] && write_checksum "$file"
done

for file in ../e-voting-libraries-domain/target/e-voting-libraries-domain-*.jar; do
    [[ -f "$file" ]] && write_checksum "$file"
done

for file in ../e-voting-libraries-multitenancy/target/e-voting-libraries-multitenancy-*.jar; do
    [[ -f "$file" ]] && write_checksum "$file"
done

for file in ../e-voting-libraries-protocol-algorithms/target/e-voting-libraries-protocol-algorithms-*.jar; do
    [[ -f "$file" ]] && write_checksum "$file"
done

for file in ../e-voting-libraries-xml/target/e-voting-libraries-xml-*.jar; do
    [[ -f "$file" ]] && write_checksum "$file"
done

for file in ../e-voting-libraries-ui/target/e-voting-libraries-ui-*.zip; do
    [[ -f "$file" ]] && write_checksum "$file"
done

for file in ../e-voting-libraries-toolbox/target/e-voting-libraries-toolbox-*.jar; do
    [[ -f "$file" ]] && write_checksum "$file"
done

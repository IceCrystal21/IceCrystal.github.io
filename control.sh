#!/bin/bash
#Control Script
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
. ./text_helper.sh

. "$SCRIPT_DIR"/f_feature1.sh

. "$SCRIPT_DIR"/s_feature1.sh "$folder1" "${array1[@]}"

. "$SCRIPT_DIR"/f_feature2.sh "${array1[@]}"
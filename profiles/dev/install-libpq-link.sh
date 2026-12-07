#!/bin/bash

source ${ROOT_DIR}/colors.sh
source ${ROOT_DIR}/functions.sh

# libpq is keg-only, so link it to get psql on the PATH
if command -v psql >/dev/null 2>&1; then
    msg "psql already on PATH"
else
    msg "linking libpq"
    run brew link --force libpq
fi

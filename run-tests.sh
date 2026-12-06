#!/bin/bash
cd "$(dirname "$0")" && docker compose --profile tests run --rm --build tests

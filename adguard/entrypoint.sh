#!/bin/sh
set -eu

adguard-cli config set listen_address 127.0.0.1
adguard-cli start
adguard-cli status

tail -f /dev/null
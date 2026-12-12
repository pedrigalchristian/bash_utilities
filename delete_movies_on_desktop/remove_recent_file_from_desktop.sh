#!/usr/bin/env bash

cd ~/Desktop

rm "$(ls -t | grep -e ".*mov$" | head -1)"
#!/usr/bin/env bash
#
# Permanently delete the most recently modified .mov file on the Desktop
# (for example, the last screen recording). Not moved to the Trash.

cd ~/Desktop

rm "$(ls -t | grep -e ".*mov$" | head -1)"
#!/bin/sh

echo "Setting up sudo\n"
echo "==============="

su -c "emerge app-admin/sudo-rs && ln -sf /usr/bin/sudo-rs /usr/bin/sudo"


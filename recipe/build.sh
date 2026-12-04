#!/bin/bash

sed -i.bak 's/^BINDIR.*//g' Makefile

# Build
make clean
make

# Install
DESTDIR=${PREFIX} BINDIR=/bin/ make install


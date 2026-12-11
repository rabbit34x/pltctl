#!/bin/bash

mkdir -p idea
FILE="$HOME/plt/idea/$(date +%Y%m%d%H%M%S).txt"

cat << EOS > "$FILE"
============================================================
date: $(date "+%Y-%m-%d %H:%M:%S")
title: <title>
tags: []
============================================================

EOS

vim -c '/<title>' "$FILE"


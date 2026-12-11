#!/bin/bash

mkdir -p notebook
FILE="$HOME/plt/notebook/$(date +%Y%m%d%H%M%S).txt"

cat << EOS > "$FILE"
============================================================
date: $(date "+%Y-%m-%d %H:%M:%S")
title: <title>
tags: []
============================================================

Q. 質問
  
H. 仮説

E. 検証

R. 結果

>> 結論：

EOS

vim -c '/<title>' "$FILE"


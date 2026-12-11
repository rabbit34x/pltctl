#!/bin/bash

rg --with-filename '^title:' notebook/ |
  fzf |
  cut -d: -f1 |
  xargs -r vim


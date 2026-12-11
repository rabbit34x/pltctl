#!/bin/bash

rg --with-filename '^title:' idea/ |
  fzf |
  cut -d: -f1 |
  xargs -r vim


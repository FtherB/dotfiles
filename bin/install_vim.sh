#!/bin/bash

# Reference: https://qiita.com/uhooi/items/5bd6a3c58b2ff3eed959

CURRENT_DIR=`dirname $0`
VIM_ROOT=${HOME}/vim/vim
VIM_INSTALL_DIR=${HOME}/.local/vim

cd ${VIM_ROOT}
git fetch --prune origin
git rebase origin/master

make distclean
rm -f src/auto/config.cache

./configure \
  --enable-cscope \
  --enable-fail-if-missing \
  --enable-luainterp=yes \
  --with-lua-prefix=/opt/homebrew/Cellar/lua/5.4.6 \
  --enable-python3interp=yes \
  --with-python3-command=python \
  --enable-rubyinterp=yes \
  --prefix="${VIM_INSTALL_DIR}" \
  --datadir="${VIM_INSTALL_DIR}/share"
  --with-compiledby=FtherB \
  --with-tlib=ncurses \
  CFLAGS='-I/opt/homebrew/include'

make prefix="${VIM_INSTALL_DIR}" \
    VIMRCLOC="${VIM_INSTALL_DIR}/share/vim"

make install prefix="${VIM_INSTALL_DIR}" \
    VIMRCLOC="${VIM_INSTALL_DIR}/share/vim"

cd ${CURRENT_DIR}

#!/bin/bash

echo 'Removing tmux'
rm -rf ${HOME}/.local/tmux

cd ${HOME}
cd tmux_build

# git clone https://github.com/tmux/tmux.git
cd tmux

git fetch --prune origin
git rebase origin/master

sh ./autogen.sh

if [ `uname` = "Darwin" ]; then
    if [ -d '/opt/homebrew/Cellar/jemalloc' ]; then
        PKG_CONFIG_PATH=${HOME}/.local/libtool/lib/pkgconfig ./configure --enable-jemalloc --prefix=${HOME}/.local/tmux --enable-sixel --enable-utf8proc LDFLAGS="-L${HOME}/.local/buildtools/lib" CFLAGS="-I${HOME}/.local/buildtools/include"
    else
        PKG_CONFIG_PATH=${HOME}/.local/libtool/lib/pkgconfig ./configure --disable-jemalloc --prefix=${HOME}/.local/tmux --enable-sixel --enable-utf8proc LDFLAGS="-L${HOME}/.local/buildtools/lib" CFLAGS="-I${HOME}/.local/buildtools/include"
    fi
else
    PKG_CONFIG_PATH=${HOME}/.local/libtool/lib/pkgconfig ./configure --prefix=${HOME}/.local/tmux --enable-sixel --enable-utf8proc LDFLAGS="-L${HOME}/.local/buildtools/lib" CFLAGS="-I${HOME}/.local/buildtools/include"
fi

make
make install

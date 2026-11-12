#!/bin/bash

# Compute images do not expose the login node's development headers.
export CC=/usr/bin/gcc
export CXX=/usr/bin/g++
spack_prefix=/mnt/software/spack/opt/spack/linux-ubuntu22.04-x86_64_v3/gcc-12.1.0
boost_prefix=$spack_prefix/boost-1.82.0-bcbtzug7evlvf6xeisklxnl7ttliqgbl
png_prefix=$spack_prefix/libpng-1.6.39-eyzl5upcbrju5jyftq62yy275hdxv54d
export CPLUS_INCLUDE_PATH="$boost_prefix/include:$png_prefix/include${CPLUS_INCLUDE_PATH:+:$CPLUS_INCLUDE_PATH}"
export LIBRARY_PATH="$boost_prefix/lib:$png_prefix/lib${LIBRARY_PATH:+:$LIBRARY_PATH}"
export LD_LIBRARY_PATH="$boost_prefix/lib:$png_prefix/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"

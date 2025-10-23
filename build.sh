#!/bin/bash
echo rm workspace/rocket64x1/*.v
rm workspace/rocket64x1/*.v

# rm workspace/rocket64x1/*.v > /dev/null 2>&1
# rm workspace/rocket64x1/*.dts > /dev/null 2>&1
# rm workspace/rocket64x1/vivado* -r > /dev/null 2>&1
# rm workspace/rocket64x1/system* -r > /dev/null 2>&1

make CONFIG=rocket64x1 BOARD=genesys2 bitstream

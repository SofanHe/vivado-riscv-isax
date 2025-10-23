make CONFIG=rocket64b1ISAX BOARD=genesys2 vhdl
pushd workspace/rocket64b1ISAX/
cat ISAXBlackBox.v srams.v system-genesys2.v > rocket.v
zip ROCKET.zip rocket.vhdl rocket.v
mv ROCKET.zip ../../
popd
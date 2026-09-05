#!/bin/sh
# Lint gate for the Nebula digital benchmark. Zero warnings is the pass bar.
#
# soc_top is the benchmark top. Verilator only elaborates what the top
# reaches, so anything outside that hierarchy is merely parsed and its
# warnings never surface. Those modules are linted as their own tops:
#
#   l1_i_cache_8kb      instruction cache, plus tag_memory_92x64 and
#   read_buffer_i_cache id_memory_256x64 underneath it. The fetch stage
#                       still reads its own i_mem, so this side is built and
#                       verified but not yet spliced into processor_top.
#   axi_lite_master     the processor's old direct path to the bus. The data
#                       side now runs through the d-cache, which owns master
#                       port m1, so this is kept but unwired.
export PATH="$(cd "$(dirname "$0")/../oss-cad-suite/bin" && pwd):$PATH"
cd "$(dirname "$0")"

TOPS="soc_top l1_i_cache_8kb read_buffer_i_cache axi_lite_master"

rc=0
for top in $TOPS; do
    if verilator --lint-only -Wall --top-module "$top" *.v "$@"; then
        echo "PASS  $top"
    else
        echo "FAIL  $top"
        rc=1
    fi
done
exit $rc

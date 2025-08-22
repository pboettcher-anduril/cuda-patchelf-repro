
Repro for a new glitch that appeared in 25.05.

The failure appears during a cudaMemcpyToSymbol() that appears in a shared library, when both autoAddDriverRunpath is included, AND separateDebugInfo = true.  The error is an unsuccesful return status from that function:

API error with cudaMemcpyToSymbol: device kernel image is invalid

Invariants:
* CUDA version.  Same effect 11.8 and 12.2.
* stdenv used: occurs in all of gcc 14, clang 16, and clang 18 stdenvs

Deltas:
* Fails as-is
* Works when separateDebugInfo = false
* Works when autoAddDriverRunpath is removed
* Works if static library is used for the cuda-symbol library
* Works if an extra EMPTY CPP FILE is added to cuda-symbol.so

Whatever binary modifications happen inside separateDebugInfo and autoAddDriverRunpath appear to be harmful when applied to the shared library cuda-symbol.so, not the main executable.

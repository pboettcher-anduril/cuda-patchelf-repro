{
  lib,
  stdenv,
  cmake,
  cudaPackages,
  autoAddDriverRunpath
}:
# The derivation for building this package.
stdenv.mkDerivation {
  name = "cuda-symbol-test";
  src = ./.;

  nativeBuildInputs = [
    cmake
    autoAddDriverRunpath
    cudaPackages.cuda_nvcc
  ];

  buildInputs = [
    cudaPackages.cuda_nvcc
    cudaPackages.cuda_cudart
  ];

  cmakeFlags = [
    (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
  ];

  shellHook = ''
    export PS1='\[$(tput sgr0)\]\[\033[38;5;27m\]\w\[$(tput sgr0)\]\[\033[38;1;32m\] [''${pname:-''$name}] \[\033[0;36m\]($(git branch --show-current 2>/dev/null)\[\033[0m\]\[\033[0;33m\]$([[ -n "$(git status -s 2> /dev/null)" ]] && echo -e "*")\[\033[0;36m\])\[\033[0m\] \\$ \[$(tput sgr0)\]';
    export CUDAARCHS="${cudaPackages.flags.cmakeCudaArchitecturesString}"
    setupCUDAToolkitCompilers
  '';

  separateDebugInfo = true;
}

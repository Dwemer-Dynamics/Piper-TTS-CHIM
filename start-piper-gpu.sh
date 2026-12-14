#!/bin/bash

cd /home/dwemer/piper/

source /home/dwemer/python-piper/bin/activate

# Ask the venv for its site-packages, since its Python version depends on the distro.
site_packages="$(python -c 'import sysconfig; print(sysconfig.get_paths()["purelib"])')"
export LD_LIBRARY_PATH=$site_packages/nvidia/cuda_runtime/lib:$site_packages/nvidia/cuda_nvrtc/lib:$site_packages/nvidia/cudnn/lib:$LD_LIBRARY_PATH

python -m piper.http_server --data-dir "/home/dwemer/piper/voices" --download-dir "/home/dwemer/piper/voices" -m "/home/dwemer/piper/voices/en_US-amy-low.onnx" --cuda &> log.txt &



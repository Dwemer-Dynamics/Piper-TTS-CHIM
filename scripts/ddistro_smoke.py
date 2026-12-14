"""Smoke test for ddistro_component: Piper loads a bundled voice, on CUDA for the GPU variant."""
import os

import onnxruntime
import piper.http_server  # noqa: F401
from piper import PiperVoice

VOICE = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "voices", "en_US-amy-low.onnx")

if os.environ.get("DDISTRO_COMPONENT_VARIANT", "cpu") == "cpu":
    PiperVoice.load(VOICE)
    print("Piper loads a voice on CPU.")
else:
    # Load the venv's CUDA and cuDNN libraries, as start-piper-gpu.sh does through LD_LIBRARY_PATH.
    onnxruntime.preload_dlls()
    session = onnxruntime.InferenceSession(VOICE, providers=["CUDAExecutionProvider"])
    if session.get_providers()[0] != "CUDAExecutionProvider":
        raise SystemExit(f"onnxruntime fell back to {session.get_providers()}.")
    print("Piper's voice model loads on CUDA.")

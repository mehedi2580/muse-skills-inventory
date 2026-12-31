---
name: f5-tts
description: Open-source flow-matching text-to-speech with zero-shot voice cloning (SWivid/F5-TTS). Use when generating speech in a cloned voice from a short reference clip, running F5-TTS or E2-TTS inference via the f5-tts_infer-cli command, the f5-tts_infer-gradio web UI, or the Python F5TTS API, batching long text with chunk inference, doing multi-speaker/multi-style generation, or fine-tuning an F5-TTS checkpoint. Covers install, CLI flags, .toml configs, Python API parameters, and common pitfalls (30s single-generation limit, <12s reference audio, FFmpeg requirement).
---

# F5-TTS

F5-TTS is an open-source text-to-speech system (paper: arXiv:2410.06885) built on a **Diffusion Transformer with ConvNeXt V2**, trained with flow matching. It does **zero-shot voice cloning**: give it a short reference recording of a voice plus its transcript, and it reads any new text in that voice — no training or fine-tuning needed for a new voice. Official repo: https://github.com/SWivid/F5-TTS

## Model variants

- **F5TTS_v1_Base** — the current default/recommended model (v1 base, released 2025/03/12, better training and inference performance). Use this unless you have a reason not to.
- **F5TTS_Base** — the original base model. Only this one supports the BigVGAN vocoder (`--vocoder_name bigvgan`).
- **E2TTS_Base** — E2-TTS, a Flat-UNet Transformer reproduction of the E2-TTS paper. Alternative backbone, same interface.

Pre-trained checkpoints are hosted at https://huggingface.co/SWivid/F5-TTS and are **automatically downloaded on first inference run** (first run needs internet). Community checkpoints for more languages are listed in `src/f5_tts/infer/SHARED.md` in the repo. The official models are natively English + Chinese; other languages work best via zero-shot cloning from a reference clip in that language or via a community checkpoint.

**Sway Sampling** is an inference-time flow-step sampling strategy that greatly improves quality; it is controlled by `sway_sampling_coef` (default `-1` in the Python API, meaning use the model config default).

## License (important)

Code is **MIT**. Pre-trained models are **CC-BY-NC** (non-commercial) because the training data (Emilia) is an in-the-wild dataset. Do not use the official model weights for commercial work; fine-tuned or community checkpoints may have different terms — check each checkpoint's license.

## Installation

Requires Python >= 3.10 and FFmpeg. Install PyTorch for your device **before** installing f5-tts.

```bash
# Environment (conda or venv)
conda create -n f5-tts python=3.11
conda activate f5-tts
conda install ffmpeg

# PyTorch — NVIDIA GPU example (match your CUDA version)
pip install torch==2.8.0+cu128 torchaudio==2.8.0+cu128 --extra-index-url https://download.pytorch.org/whl/cu128

# Apple Silicon: plain install works
# pip install torch torchaudio
# AMD GPU (ROCm) and Intel GPU (XPU) builds also exist — see the README.

# Inference only: pip package
pip install f5-tts

# Training / fine-tuning: local editable install
git clone https://github.com/SWivid/F5-TTS.git
cd F5-TTS
pip install -e .
```

Docker is also available (`ghcr.io/swivid/f5-tts:main`); see the README for the build/run commands.

## Core concepts

- **Reference audio + reference text**: the voice is cloned from a short clip (`ref_audio`) and its exact transcript (`ref_text`). The transcript matters — an inaccurate transcript degrades quality.
- **30-second single-generation limit**: one generation is at most 30s **total**, prompt audio + generated audio combined. `f5-tts_infer-cli` and the Gradio app automatically chunk longer text, so long scripts still work — just expect chunk boundaries.
- **Reference audio is clipped to ~12s**: use a clip under 12s, with ~1s of silence at the end so the last word isn't truncated mid-word.
- **Chunk inference**: long `gen_text` is split into chunks, generated separately, and cross-faded together (`cross_fade_duration`, default 0.15s).
- **Vocoder**: Vocos by default (mel-to-waveform). BigVGAN is an option only for `F5TTS_Base`.

## CLI inference — `f5-tts_infer-cli`

```bash
# Basic: flags (leave --ref_text "" to auto-transcribe the reference with an ASR
# model — costs extra GPU memory)
f5-tts_infer-cli --model F5TTS_v1_Base \
  --ref_audio "ref_audio.wav" \
  --ref_text "The content, subtitle or transcription of reference audio." \
  --gen_text "Some text you want the TTS model to generate for you."

# Default settings (runs src/f5_tts/infer/examples/basic/basic.toml)
f5-tts_infer-cli

# With your own .toml config
f5-tts_infer-cli -c custom.toml

# Custom checkpoint path
f5-tts_infer-cli --ckpt_file ckpts/F5TTS_v1_Base/model_1250000.safetensors

# BigVGAN vocoder (F5TTS_Base only)
f5-tts_infer-cli --model F5TTS_Base --vocoder_name bigvgan --load_vocoder_from_local

# Full flag list
f5-tts_infer-cli --help
```

### .toml config (basic)

```toml
# F5TTS_v1_Base | E2TTS_Base
model = "F5TTS_v1_Base"
ref_audio = "infer/examples/basic/basic_ref_en.wav"
# If an empty "", transcribes the reference audio automatically.
ref_text = "Some call me nature, others call me mother nature."
gen_text = "I don't really care what you call me. I've been a silent spectator, watching species evolve, empires rise and fall. But always remember, I am mighty and enduring."
# File with text to generate. Ignores gen_text above.
gen_file = ""
remove_silence = false
output_dir = "tests"
```

### .toml config (multi-speaker / multi-style)

Use `gen_file` pointing at a text file and mark voice changes with `[main]`, `[town]`, `[country]` etc. in the text, with a `[voices.<name>]` section per voice:

```toml
model = "F5TTS_v1_Base"
ref_audio = "infer/examples/multi/main.flac"
ref_text = ""
gen_text = ""
gen_file = "infer/examples/multi/story.txt"
remove_silence = true
output_dir = "tests"

[voices.town]
ref_audio = "infer/examples/multi/town.flac"
ref_text = ""

[voices.country]
ref_audio = "infer/examples/multi/country.flac"
ref_text = ""
```

Example files: `src/f5_tts/infer/examples/multi/story.toml` and `story.txt` in the repo.

## Gradio web UI — `f5-tts_infer-gradio`

```bash
f5-tts_infer-gradio
f5-tts_infer-gradio --port 7860 --host 0.0.0.0
f5-tts_infer-gradio --share        # public share link — do NOT use with private voice samples
f5-tts_infer-gradio --inbrowser    # auto-open in default browser
```

Features: basic TTS with chunk inference, multi-style / multi-speaker generation, voice chat powered by Qwen2.5-3B-Instruct, and custom inference with more language support. The app loads TTS models first, then loads the ASR model only if `ref_text` is not provided, and the LLM only for voice chat. It can also be embedded as a component in a larger Gradio app (`from f5_tts.infer.infer_gradio import app`, then `app.render()` inside your `gr.Blocks`).

## Python API

```python
from f5_tts.api import F5TTS

f5tts = F5TTS()  # downloads F5TTS_v1_Base automatically on first use

wav, sr, spec = f5tts.infer(
    ref_file="ref_audio.wav",
    ref_text="Some call me nature, others call me mother nature.",
    gen_text="I don't really care what you call me. I've been a silent spectator...",
    file_wave="output.wav",   # optional: save WAV
    file_spec="output.png",   # optional: save spectrogram image
    seed=None,                # None = random seed; pass an int for reproducibility
)
```

`F5TTS(...)` constructor options: `model="F5TTS_v1_Base"`, `ckpt_file=""` (custom checkpoint path), `vocab_file=""`, `ode_method="euler"`, `use_ema=True`, `vocoder_local_path=None`, `device=None` (auto-detected), `hf_cache_dir=None`.

Key `infer()` parameters (defaults from `src/f5_tts/api.py`):

| Parameter | Default | Notes |
|---|---|---|
| `target_rms` | `0.1` | Loudness normalization of the reference |
| `cross_fade_duration` | `0.15` | Seconds of cross-fade between chunks |
| `sway_sampling_coef` | `-1` | Sway sampling strength; `-1` = config default |
| `cfg_strength` | `2` | Classifier-free guidance strength |
| `nfe_step` | `32` | Number of function evaluations (ODE steps); higher = slower, often better |
| `speed` | `1.0` | Speaking rate multiplier |
| `fix_duration` | `None` | Force a fixed output duration in seconds |
| `remove_silence` | `False` | Trim silence from the generated WAV |
| `seed` | `None` | Random seed; the used seed is available as `f5tts.seed` afterwards |

`f5tts.transcribe(ref_audio, language=None)` transcribes a reference clip when you don't have its transcript.

## Fine-tuning

- Quick start via Gradio: `f5-tts_finetune-gradio`
- Or with Hugging Face Accelerate — see the training & fine-tuning guidance linked from the README (`src/f5_tts/train/README.md` in the repo).
- Tip from the docs: turn off `use_ema` when using an early-stage fine-tuned checkpoint (one that has only had a few updates).

## Common patterns

- **Narrate a long script**: put the text in a file and use `gen_file` in a `.toml` config (or the Gradio app); chunking is automatic.
- **Dialogue / audiobook with several voices**: multi-speaker `.toml` with `[voices.<name>]` sections and `[name]` markers in the text file.
- **Reproducible output**: pass a fixed `seed` to `infer()` (or set it in the CLI config); the seed used is stored on `f5tts.seed`.
- **Batch jobs**: loop over texts in Python with a single `F5TTS()` instance — model load happens once in the constructor.
- **Real-time / streaming**: the repo ships a socket server/client (`python src/f5_tts/socket_server.py`, `python src/f5_tts/socket_client.py`; needs PyAudio, `sudo apt-get install portaudio19-dev && pip install pyaudio`). For production serving, see the Triton + TensorRT-LLM runtime in `src/f5_tts/runtime/triton_trtllm/README.md`.

## Common pitfalls

- **Reference audio too long**: keep it under 12s (longer clips are clipped), and leave ~1s of silence at the end to avoid truncating mid-word.
- **Wrong or missing `ref_text`**: the transcript must match the reference audio. If you leave `ref_text` empty, an ASR model transcribes it automatically — convenient, but uses extra GPU memory and can mis-transcribe.
- **Blank / silent output**: check that FFmpeg is installed.
- **Uppercase letters are spelled out**: `K.F.C.` style text is uttered letter by letter; use lowercase for common words.
- **Punctuation and spacing matter**: add spaces or punctuation to introduce pauses; after a sentence-ending English punctuation mark, put a space, otherwise the chunker won't treat it as a sentence boundary.
- **Numbers in Chinese**: preprocess numbers to Chinese characters if you want them read in Chinese, otherwise they are read in English.
- **30s limit per generation**: a single generation (prompt + output) caps at 30s; longer text relies on automatic chunking, so very long single sentences may still be split.
- **First run downloads weights**: the model is fetched from Hugging Face on first use, so the first run needs internet and takes a while (~1.2GB).
- **Gradio app uses more GPU memory than the CLI**: it can load the ASR and LLM models in addition to TTS.
- **`--share` exposes your app publicly**: don't use it on a machine with private voice samples.
- **Early-stage fine-tuned checkpoints**: turn off `use_ema` if quality is poor with a checkpoint that has only had a few training updates.

## Links

- Repo / README: https://github.com/SWivid/F5-TTS
- Inference guide: https://github.com/SWivid/F5-TTS/blob/main/src/f5_tts/infer/README.md
- Python API source: https://github.com/SWivid/F5-TTS/blob/main/src/f5_tts/api.py
- Checkpoints: https://huggingface.co/SWivid/F5-TTS
- Community checkpoints (more languages): `src/f5_tts/infer/SHARED.md` in the repo
- Paper: https://arxiv.org/abs/2410.06885
- Demo page: https://swivid.github.io/F5-TTS/

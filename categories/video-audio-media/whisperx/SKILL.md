---
name: whisperx
description: "WhisperX provides local speech-to-text transcription using OpenAI Whisper, with high-quality offline recognition, no API key required, word-level timestamps, and optional speaker diarization. Use when transcribing audio or video to text, when word-level timestamps are needed (subtitles, caption sync, lyric alignment), or when identifying who spoke when in multi-speaker audio."
metadata:
  {
    "openclaw":
      {
        "emoji": "🎙️",
        "requires": { "bins": ["python3", "ffmpeg"] },
        "install": ["pip install whisperx"],
      },
  }
---

# WhisperX Speech Recognition Skill

**Local offline speech-to-text** - A WhisperX-powered speech recognition skill for OpenClaw. Up to 30x faster than standard OpenAI Whisper, runs fully offline with no API key required.

## Features

- **Pure ASR**: Converts voice messages to text only — no voice replies generated
- **Fully offline**: Model runs locally, no internet or API key needed
- **Word-level timestamps**: Precise per-word time alignment
- **90+ languages**: Includes auto language detection
- **Speaker diarization**: Optional, requires a HuggingFace token

## Installation

```bash
# Install ffmpeg (macOS)
brew install ffmpeg

# Install ffmpeg (Ubuntu/Debian)
apt-get install ffmpeg

# Install WhisperX
pip install whisperx
# or using uvx:
uvx whisperx
```

GPU users: ensure CUDA 12.8 is installed for faster inference.

## Usage

```bash
# Basic transcription (auto-detect language)
whisperx path/to/audio.wav

# Specify model and language
whisperx  --model small --language zh path/to/audio.wav

# CPU mode (low memory)
whisperx --model small --device cpu --compute_type int8  path/to/audio.wav

# Speaker diarization (requires a HuggingFace read token; accept the user
# agreement for pyannote/speaker-diarization-community-1 first)
whisperx path/to/audio.wav --model large-v2 --diarize --hf_token <YOUR_HF_TOKEN>

# Word-level timestamps highlighted in the output
whisperx path/to/audio.wav --model large-v2 --diarize --highlight_words True
```

## GPU requirements

WhisperX runs on CPU, but GPU acceleration is strongly recommended — the
faster-whisper backend delivers up to 70x realtime transcription with
large-v2 on GPU.

- **GPU:** install the CUDA toolkit 12.8 *before* installing WhisperX. Skip
  this step if using CPU only.
- **VRAM:** large-v2 needs under 8 GB GPU memory with `beam_size=5`. If low
  on GPU memory, reduce batch size (`--batch_size 4`), use a smaller model
  (`--model base`), or use a lighter compute type (`--compute_type int8`,
  may reduce accuracy).
- **Compute type:** `float16` on CUDA GPUs; `int8` on CPU (or for low GPU
  memory).
- **Faster alignment:** for long audio or batch pipelines on GPU, install
  Numba (`pip install "whisperx[fast]"`) to accelerate phoneme alignment by
  up to 30x–100x.
- **No GPU:** use `--device cpu --compute_type int8`, and prefer `base` or
  `small` models. Cloud demos exist on Replicate if no local GPU is
  available.

## Python API

```python
import whisperx

device = "cuda"  # or "cpu"
compute_type = "float16"  # "int8" if low on GPU mem / on CPU

# 1. Transcribe
model = whisperx.load_model("large-v2", device, compute_type=compute_type)
audio = whisperx.load_audio("audio.wav")
result = model.transcribe(audio, batch_size=16)

# 2. Align for word-level timestamps
model_a, metadata = whisperx.load_align_model(
    language_code=result["language"], device=device
)
result = whisperx.align(
    result["segments"], model_a, metadata, audio, device,
    return_char_alignments=False,
)

# 3. (Optional) Diarize and assign speakers to words
from whisperx.diarize import DiarizationPipeline
diarize_model = DiarizationPipeline(token="<HF_TOKEN>", device=device)
diarize_segments = diarize_model(audio)
result = whisperx.assign_word_speakers(diarize_segments, result)
```

Low on GPU memory? Delete a model after its step before loading the next:
`import gc, torch; gc.collect(); torch.cuda.empty_cache(); del model`.

## Notes

- **Dependencies**: `whisperx`, `ffmpeg`
- **Supported formats**: MP3, WAV, OGG, FLAC, M4A, OPUS, AAC, and all other ffmpeg-supported formats
- **Model cache**: Downloaded automatically to `~/.cache/whisper/` on first run
- **Recommended models**: `base` or `small` for CPU; `large-v3` for GPU
- **Limitations** (per the official README): words with characters outside
  the alignment model's dictionary (e.g. "2014." or "£13.60") get no timing;
  overlapping speech is not handled well; diarization is far from perfect;
  a language-specific wav2vec2 model is needed for alignment.

## Source & official docs

- Community skill source: ClawHub skill by niuzb (MIT-0), mirrored at
  https://github.com/Lord1Egypt/RA-Skills (`skills/community/clawhub/w/whisperx`).
  Frontmatter normalized and GPU/diarization/Python-API sections added from
  the official docs.
- Official WhisperX repo: https://github.com/m-bain/whisperX
- WhisperX paper (INTERSPEECH 2023):
  https://www.robots.ox.ac.uk/~vgg/publications/2023/Bain23/bain23.pdf

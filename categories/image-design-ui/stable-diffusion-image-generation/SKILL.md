---
name: stable-diffusion-image-generation
description: "Build Stable Diffusion pipelines with HuggingFace Diffusers. Use when generating images from text, performing img2img, inpainting, using ControlNet, loading LoRAs, fine-tuning with DreamBooth, or deploying diffusion models. Triggers: 'Stable Diffusion', 'SDXL', 'SD 3', 'Flux', 'Diffusers', 'text-to-image', 'inpainting', 'ControlNet', 'LoRA training', 'DreamBooth'."
---

# Stable Diffusion — Expert Decision Guide

Claude already knows Diffusers API basics. This skill adds **expert judgment** for non-obvious choices.

## Model selection decision tree

| Need                        | Model               | Why                                                    |
| --------------------------- | ------------------- | ------------------------------------------------------ |
| General purpose, fast       | **SD 1.5**          | Smallest VRAM, largest LoRA ecosystem                  |
| High quality, 1024px native | **SDXL**            | Best quality/speed tradeoff today                      |
| Best text rendering         | **SD 3.0 / SD 3.5** | T5 encoder understands text layout                     |
| Fastest single-step         | **SDXL + LCM LoRA** | 4 steps, `guidance_scale=1.0` — MUST use LCM scheduler |
| Best open-source overall    | **Flux.1 [dev]**    | Superior prompt following, but ~24GB VRAM              |

**Before choosing**, ask:

- What VRAM is available? (SD 1.5: 4GB, SDXL: 8GB, Flux: 24GB, or use `enable_model_cpu_offload()` to halve)
- Do they need a specific LoRA? (Check which base model it targets — **using a LoRA on the wrong base silently produces garbage**)
- Is speed or quality the priority?

## Scheduler selection (the non-obvious part)

Claude knows the scheduler list. Here's what it doesn't know:

- **DPMSolverMultistep** is the default safe choice (20 steps, excellent quality). But it **fails with LCM** — you MUST use `LCMScheduler` with LCM LoRAs.
- **EulerAncestral** adds stochasticity — better for creative exploration but **non-deterministic even with fixed seed**.
- **DDIM** is the only scheduler that supports **meaningful interpolation between latents** (for morphing/animation).
- **UniPC** matches DPMSolver quality in fewer steps but has **compatibility issues with some custom models**.

## Guidance scale sweet spots (not in docs)

| Model  | Sweet spot  | Too low            | Too high                                    |
| ------ | ----------- | ------------------ | ------------------------------------------- |
| SD 1.5 | 7-9         | <5: ignores prompt | >12: oversaturated, artifacts               |
| SDXL   | 5-8         | <3: unfocused      | >10: harsh contrast                         |
| SD 3.x | 4-7         | <2: random         | >8: burnt highlights                        |
| Flux   | 3.5 (fixed) | N/A                | N/A — Flux uses guidance embedding, not CFG |
| LCM    | 1.0 (fixed) | N/A                | >2: destroys output completely              |

## NEVER do

- **NEVER use `guidance_scale > 2` with LCM** — it will produce noise/artifacts. LCM was trained with `guidance_scale=1.0`.
- **NEVER mix LoRA base models** — a LoRA trained on SD 1.5 loaded into SDXL produces corrupted output with no error message.
- **NEVER set `height`/`width` that aren't multiples of 8** — silent misalignment causes border artifacts.
- **NEVER skip `pipe.vae = pipe.vae.to(dtype=torch.float32)`** when getting black images — VAE is numerically unstable in fp16 on many models (especially SDXL).
- **NEVER use `num_inference_steps < 15` without LCM/Turbo** — standard schedulers need minimum ~20 steps for coherent output.
- **NEVER forget to `.fuse_lora()` or set scale** after loading a LoRA — without this, the LoRA has zero effect and you'll debug for hours.
- **NEVER use `enable_sequential_cpu_offload()` in production** — it's ~3x slower than `enable_model_cpu_offload()`. Use it only when the latter still OOMs.
- **NEVER exceed 77 tokens in a prompt for SD 1.5/SDXL** — tokens beyond 77 are silently truncated. Use prompt weighting `(word:1.5)` instead of repetition.
- **NEVER assume safety_checker=None is safe for production** — disabling it removes NSFW filtering. Keep it on for user-facing apps.

## ControlNet: which preprocessor for which task

| I want to preserve... | ControlNet | Preprocessor         | Key gotcha                                                                 |
| --------------------- | ---------- | -------------------- | -------------------------------------------------------------------------- |
| Overall structure     | `canny`    | Canny edge detection | Low/high thresholds matter hugely — default (100,200) often too aggressive |
| Human pose only       | `openpose` | OpenPose             | Fails silently on non-human subjects                                       |
| 3D spatial layout     | `depth`    | MiDaS / Zoe          | `conditioning_scale` > 1.0 causes depth map to override prompt entirely    |
| Architectural lines   | `mlsd`     | M-LSD                | Only detects straight lines — useless for organic subjects                 |
| Rough concept         | `scribble` | HED / pidinet        | Most forgiving — good starting point when unsure                           |

## img2img `strength` calibration

- `0.3-0.4`: Color/style shift, structure preserved (touch-up)
- `0.5-0.7`: Significant transformation, composition kept (style transfer)
- `0.8-1.0`: Near-complete regeneration (only vague shapes kept)
- **The common mistake**: setting strength too high for edits. Start at 0.3 and increase.

## Memory optimization decision order

Apply **in this order**, stop when VRAM fits:

1. `torch_dtype=torch.float16` (always do this — 50% savings, no quality loss)
2. `pipe.enable_model_cpu_offload()` (moderate slowdown, large savings)
3. `pipe.enable_vae_slicing()` + `pipe.enable_vae_tiling()` (needed for >1024px)
4. `pipe.enable_attention_slicing()` (small extra savings)
5. `pipe.enable_xformers_memory_efficient_attention()` (if xformers available)
6. `pipe.enable_sequential_cpu_offload()` (last resort — very slow)

## References

Load these **only when needed** for the specific task:

- **[Advanced Usage](references/advanced-usage.md)** — MANDATORY before: building custom pipelines from components, writing custom denoising loops, fine-tuning (DreamBooth/LoRA/Textual Inversion), IP-Adapter, SDXL Refiner, T2I-Adapter, quantization, production deployment, callbacks, multi-GPU. **Do NOT load** for standard generation, img2img, inpainting, or ControlNet — the SKILL.md body is sufficient.

- **[Troubleshooting](references/troubleshooting.md)** — MANDATORY when: encountering errors (CUDA OOM, black images, package conflicts, LoRA loading failures, ControlNet not conditioning, hub download issues). **Do NOT load** proactively — only when a specific error needs debugging.

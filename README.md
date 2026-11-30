# runpod-manim

Pod image for manimgl QA and preview renders on RunPod: TeX Live, ffmpeg, Xvfb, manimgl 1.7.2 in
`/root/manim-venv`, and the studio fonts. Built on `runpod/base` so SSH works with the RunPod account's keys.

Image: `ghcr.io/wisnercelucus/runpod-manim:latest` (built by GitHub Actions on every push to `main`).

Used by `content-creation/studio/manim/runpod_qa.sh`. No code or keys in the image; episodes are copied in at render time.

Fonts (SIL Open Font License 1.1): Inter, JetBrains Mono, Newsreader, Caveat.

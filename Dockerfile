# RunPod pod image for manimgl QA/preview renders (content-creation studio/manim/runpod_qa.sh).
# Base = RunPod's own base image: keeps its /start.sh (SSH with the account's keys, Jupyter).
# Package list = the Modal manim image in content-creation/studio/manim/render_modal.py.
FROM runpod/base:2.1.1-ubuntu2404

ENV DEBIAN_FRONTEND=noninteractive \
    NVIDIA_DRIVER_CAPABILITIES=all \
    __GLX_VENDOR_LIBRARY_NAME=nvidia

RUN apt-get update -q && apt-get install -y -q --no-install-recommends \
      ffmpeg build-essential pkg-config libcairo2-dev libpango1.0-dev \
      texlive texlive-latex-extra texlive-fonts-extra texlive-latex-recommended texlive-science dvisvgm \
      xvfb xauth libgl1 libglvnd0 libglx-mesa0 libgl1-mesa-dri libegl1 libgles2 libglib2.0-0 libx11-6 libxext6 \
      libxrender1 libsm6 libxi6 libxrandr2 libxcursor1 libxinerama1 libgomp1 libpango-1.0-0 libcairo2 fontconfig \
      rsync mesa-utils python3 python3-venv python3-dev \
 && rm -rf /var/lib/apt/lists/* /usr/share/doc/texlive-doc /usr/share/doc/texmf

RUN python3 -m venv /root/manim-venv \
 && /root/manim-venv/bin/pip install --no-cache-dir "manimgl==1.7.2" "setuptools<80" pydub scipy pyyaml \
 && test -x /root/manim-venv/bin/manimgl && /root/manim-venv/bin/python -c "import importlib.metadata as m; print('manimgl', m.version('manimgl'))"

# Studio fonts (all SIL Open Font License): Inter, JetBrains Mono, Newsreader, Caveat
COPY fonts/*.ttf /usr/share/fonts/truetype/studio/
RUN fc-cache -f && mkdir -p /root/cc && touch /root/.manim_image

FROM jupyter/tensorflow-notebook

USER root

RUN pip install --upgrade pip && \
    pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu && \
    pip install transformers[tf] pysrt sentencepiece && \
    fix-permissions "/home/${NB_USER}"

COPY captions_eng.srt /home/jovyan/captions_eng.srt
COPY captions_pol.srt /home/jovyan/captions_pol.srt
COPY Translator.ipynb /home/jovyan/Translator.ipynb


USER $NB_UID
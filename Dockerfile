FROM almondsh/almond:latest

USER root
RUN apt-get update && apt-get install -y graphviz
RUN chmod +x ./binder/postBuild
USER $NB_UID
RUN jupyter labextension install @jupyterlab/plotly-extension

COPY --chown=1000:100 notebooks/ $HOME

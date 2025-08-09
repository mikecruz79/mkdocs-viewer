# MkDocs Viewer (Material)

Viewer simples e bonito para pastas com arquivos **Markdown**.

## Instalação
```bash
./setup.sh
# modo padrão (usa ./docs)
./run.sh

# apontando para outra pasta, ex.: ~/md_out
DOCS_DIR="$HOME/md_out" ./run.sh

# porta/endereço customizados
PORT=8080 ADDR=0.0.0.0 ./run.sh

cd ..
zip -r mkdocs-viewer.zip mkdocs-viewer


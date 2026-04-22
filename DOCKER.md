# Docker

## Build and run

```bash
docker compose up --build
```

Jupyter Notebook will be available at `http://localhost:8888`.

## Notes

- The bundled `ig_inception.ipynb` runs directly in this container.
- `ig-bert.ipynb` still needs a BERT SavedModel directory. The tokenizer path now defaults to `./BertModel/bert_tokenizer.pkl`, which is already in the repo.
- The container now uses a newer Debian Bullseye base so VS Code Dev Containers can attach successfully while still installing `tensorflow==1.15.5` for Python 3.7.

## VS Code

With the Dev Containers extension installed, open the repo in VS Code and run:

```text
Dev Containers: Reopen in Container
```

VS Code will attach to the existing `notebook` service from `docker-compose.yml`, and the same Jupyter server remains available on port `8888`.

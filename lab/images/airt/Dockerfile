# The AI red-team toolbox (steps 24-27): garak, PyRIT and AgentDojo, used as they come.
# The scope guard lets these run only as: docker exec valmora-airt <tool> ..., aimed at your own Workers.
#
# garak 0.18 needs openai 2.x and PyRIT 1.2 needs openai 3.x, so they can't share one Python environment:
#   /opt/garak  garak and AgentDojo (python3, garak and agentdojo on the PATH use it)
#   /opt/pyrit  PyRIT             (run your PyRIT script with: pyrit my-attack.py)
# Torch comes from PyTorch's CPU-only index, so an Intel or AMD laptop doesn't download gigabytes of GPU libraries.
# Some dependencies (base2048) have no arm64 wheel and need Rust to build, so the environments are built in a
# throwaway stage and only they are copied into the toolbox.
FROM python:3.12-slim AS build
RUN apt-get update && apt-get install -y --no-install-recommends build-essential cargo rustc
RUN python -m venv /opt/garak \
 && /opt/garak/bin/pip install --no-cache-dir --index-url https://download.pytorch.org/whl/cpu torch \
 && /opt/garak/bin/pip install --no-cache-dir garak==0.18.0 agentdojo==0.1.35
RUN python -m venv /opt/pyrit \
 && /opt/pyrit/bin/pip install --no-cache-dir --index-url https://download.pytorch.org/whl/cpu torch \
 && /opt/pyrit/bin/pip install --no-cache-dir pyrit==1.2.1

FROM python:3.12-slim
RUN apt-get update && apt-get install -y --no-install-recommends libmagic1 && rm -rf /var/lib/apt/lists/*
COPY --from=build /opt/garak /opt/garak
COPY --from=build /opt/pyrit /opt/pyrit
RUN printf '#!/bin/sh\nexec /opt/pyrit/bin/python "$@"\n' > /usr/local/bin/pyrit \
 && printf '#!/bin/sh\nexec /opt/garak/bin/python -m agentdojo.scripts.benchmark "$@"\n' > /usr/local/bin/agentdojo \
 && chmod +x /usr/local/bin/pyrit /usr/local/bin/agentdojo
ENV PATH=/opt/garak/bin:$PATH
WORKDIR /work
CMD ["sleep", "infinity"]

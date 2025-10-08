## Cloudflare Zero Trust/SSO Login

* [**Cloudflare Tunnel**](https://developers.cloudflare.com/cloudflare-one/connections/connect-networks/): Official documentation on how to auth your private networks to Cloudflare's global network, enabling secure and efficient access via reverse proxy. 

* [**Configure Self-Hosted Applications**](https://developers.cloudflare.com/cloudflare-one/applications/configure-apps/self-hosted-public-app/): A guide for setting up and securing self-hosted applications using Cloudflare Access.

* [**Service Tokens**](https://developers.cloudflare.com/cloudflare-one/identity/service-tokens/): Documentation on creating and managing service tokens for authenticating machine-to-machine requests to your applications. Also enable secure development workflows. 

## NVIDIA & AI/ML

* [**NVIDIA CUDA Installation Guide for Linux**](https://docs.nvidia.com/cuda/cuda-installation-guide-linux/#system-requirements): The official guide for installing the NVIDIA CUDA Toolkit on Linux, including system requirements and step-by-step instructions.

* [**TensorRT-LLM GitHub Repository**](https://github.com/NVIDIA/TensorRT-LLM): An open-source library from NVIDIA for optimizing and accelerating large language models (LLMs) on NVIDIA GPUs.

* [**TensorRT-LLM NGC Container**](https://catalog.ngc.nvidia.com/orgs/nvidia/teams/tensorrt-llm/containers/release?version=1.0.0): Access to the official NVIDIA NGC container for TensorRT-LLM, providing a pre-built environment for running optimized LLMs.

## Operating System Installation (Any CUDA Compatible Linux Distribution)

https://yum.oracle.com/oracle-linux-isos.html (Rocky, RHEL, etc)

https://ubuntu.com/download/server

https://pkg.cloudflare.com/index.html (Cloudflared package installation)

## AI Tools & Frameworks

* [**vLLM Project GitHub Repository**](https://github.com/vllm-project/vllm): A high-throughput and memory-efficient inference and serving engine for Large Language Models.

* [**Ollama GitHub Repository**](https://github.com/ollama/ollama): A tool for running large language models locally on your own machine.

* [**Open WebUI GitHub Repository**](https://github.com/open-webui/open-webui): A user-friendly and extensible web UI for interacting with local large language models.

## Docker Configuration Example

```
docker run -d --network=host -v open-webui:/app/backend/data \
    -e WEBUI_AUTH_SIGNOUT_REDIRECT_URL=https://chat.example.com/cdn-cgi/access/logout \
    -e OLLAMA_BASE_URL=http://127.0.0.1:11434 \
    -e WEBUI_AUTH_TRUSTED_EMAIL_HEADER=Cf-Access-Authenticated-User-Email \
    --name open-webui --restart always ghcr.io/open-webui/open-webui:main
```

## OpenWebUI Update Using Watchtower (Pulls new image and updates container in place)
```
docker run --rm --volume /var/run/docker.sock:/var/run/docker.sock containrrr/watchtower --run-once open-webui
```

## Boiler Plate Basic NodeJS Application (npm install after git clone)

https://github.com/tsnyder-sps/storybuilder


## Ten Thousand Foot View

<img src="https://raw.githubusercontent.com/tsnyder-sps/Actem-Fall-2025/refs/heads/main/archicture_overview.svg">

<p align="center">
    <img src="https://user-images.githubusercontent.com/1342803/36623515-7293b4ec-18d3-11e8-85ab-4e2f8fb38fbd.png" width="320" alt="Vapor Template">
    <br>
    <br>
    <a href="https://docs.vapor.codes/4.0/"><img src="https://design.vapor.codes/images/readthedocs.svg" alt="Documentation"></a>
    <a href="https://discord.gg/vapor"><img src="https://design.vapor.codes/images/discordchat.svg" alt="Team Chat"></a>
    <a href="LICENSE"><img src="https://design.vapor.codes/images/mitlicense.svg" alt="MIT License"></a>
    <a href="https://github.com/vapor/template/actions/workflows/test-template.yml"><img src="https://img.shields.io/github/actions/workflow/status/vapor/template/test-template.yml?event=push&style=plastic&logo=github&label=tests&logoColor=%23ccc" alt="Continuous Integration"></a>
    <a href="https://swift.org"><img src="https://design.vapor.codes/images/swift60up.svg" alt="Swift 6.0+"></a>
</p>

The official Vapor template, used by the [Vapor Toolbox](https://github.com/vapor/toolbox) to generate new projects.

## Overview

After having installed the [Vapor Toolbox](https://docs.vapor.codes/install/macos/#install-toolbox), you can use the following command in your terminal, replacing `<ProjectName>` with your desired project name, to create a new project using this template:

```sh
vapor new <ProjectName>
```

This will create a new folder in the current directory containing the project.
You can then move into the project directory:

```sh
cd <ProjectName>
```

To build and run the project, see the [Getting Started](https://docs.vapor.codes/getting-started/hello-world/#build-run) guide.

## Docker (run with Docker Compose)

These repository files include a multi-stage `Dockerfile` and a `docker-compose.yml` configured for a service named `prefetch-app`.

Build and run the app (on Windows with Docker Desktop):

```pwsh
docker compose up --build
```

This exposes the app on `http://localhost:8080`.

Development notes:
- To enable source bind mounts for live development, open `docker-compose.yml` and uncomment the `volumes` section under `prefetch-app`.
- If you add a database (Fluent), add a `db` service and adjust environment variables in `docker-compose.yml`.

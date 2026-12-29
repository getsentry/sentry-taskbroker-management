# sentry-taskbroker-management
Libraries for managing Taskbroker.


### Usage
Install [uv](https://docs.astral.sh/uv/getting-started/installation/), then run:

- `make install-dev` to install the development environment
- `make tests` to run the unit tests
- `make typecheck` to run Python type checking
- `make lint` to lint the code base and apply auto generated changes
- `make build` to build the wheels for the project and package the release

### Docker

Build the image:

```bash
docker build -t sentry-taskbroker-management:local .
```

Show available commands:

```bash
docker run --rm sentry-taskbroker-management:local --help
```

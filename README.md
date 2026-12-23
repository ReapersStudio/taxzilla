# Taxzilla

This repository contains the Taxzilla Flutter app and its NestJS API.

| Directory | Project |
| --- | --- |
| [frontend/](frontend/) | Flutter application |
| [backend/](backend/) | NestJS backend |

The [frontend README](frontend/README.md) and [backend README](backend/README.md)
contain project-specific setup instructions. The frontend fetches some dependencies
from GitHub. Use Git credentials with access to those repositories when running
`flutter pub get`. Set `SENTRY_AUTH_TOKEN` in the environment when uploading
frontend source maps.

For the backend, copy [backend/.env.sample](backend/.env.sample) to
`backend/.env` and fill in the settings for your environment before starting the API.

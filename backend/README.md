
## Description

[Nest](https://github.com/nestjs/nest) framework TypeScript starter repository.

## Installation

```bash
$ npm install
```


## Running the app

```bash
# development
$ npm run start

# watch mode
$ npm run start:dev

# production mode
$ npm run start:prod
```


## Create Resource

```bash
# crud module
$ nest g resource `resource_name`
```


## Test

```bash
# unit tests
$ npm run test

# e2e tests
$ npm run test:e2e

# test coverage
$ npm run test:cov
```


## Deploy

### Local

```bash
# Login to AWS
$ aws ecr get-login-password --profile taxzilla-dev --region ap-south-1 | docker login --username AWS --password-stdin 533266968927.dkr.ecr.ap-south-1.amazonaws.com

# Build docker image
$ docker build -t taxzilla-backend .

# Tag image
$ docker tag taxzilla-backend:latest 533266968927.dkr.ecr.ap-south-1.amazonaws.com/taxzilla-backend:latest

# Push to ECR
$ docker push 533266968927.dkr.ecr.ap-south-1.amazonaws.com/taxzilla-backend:latest
```

### CICD

1. Download current task definition.

2. Encrypt Task Definition.

```bash
# Encrypt task definition
$ gpg --symmetric --cipher-algo AES256 stag_task_definition.json
```

3. Save Encrypiton Key to Github Actions.


## Stay in touch

- Author - [Kamil Myśliwiec](https://kamilmysliwiec.com)
- Website - [https://nestjs.com](https://nestjs.com/)
- Twitter - [@nestframework](https://twitter.com/nestframework)

## License

Nest is [MIT licensed](LICENSE).

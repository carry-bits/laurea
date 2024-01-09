# 3AM School

## Pre-requisites

* Docker
* Ruby 3.3.0
* Rails 7.1.2

## Environment variables

Create a `.env` based on `.env.sample`

```
$ cp .env.sample .env
```

## Login to Amazon ECR

```
aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin 786440620920.dkr.ecr.us-east-1.amazonaws.com
```

## Run with Docker

```
$ docker compose up
```

## Create the database

```
$ docker exec -it <DOCKER_CONTAINER_ID> bin/rails db:create
```

## Run migrations

```
$ docker exec -it <DOCKER_CONTAINER_ID> bin/rails db:migrate
```

## Running tests locally

```
$ bin/rails test:all
```

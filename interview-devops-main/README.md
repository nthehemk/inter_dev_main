# DevOps Engineer — Practical Interview Task

A short, hands-on exercise for a **junior DevOps engineer**. You are given a
pre-built static website in `dist/`. Your job is to ship it: containerize it,
run it locally, provision a cloud server, and deploy it automatically.

This repo contains **only stubs and instructions — no solutions**. Each file you
need to write already exists with a comment block describing what we expect.
Implement them yourself and be ready to explain every decision.

> Estimated time: ~60-90 minutes. Partial progress is fine — we care about how
> you reason, not just the finished result.

## What's provided

| Path | Your task |
|------|-----------|
| `dist/` | The website to serve (don't change the site itself) |
| `Dockerfile` | Step 1 — write the nginx image |
| `docker-compose.yml` | Step 2 — local run + health check |
| `terraform/main.tf` | Step 3 — provision a Vultr server (Debian 13) |
| `ansible/playbook.yml`, `ansible/inventory.ini` | Step 4 — configure the server + deploy |

## Prerequisites

- Docker + Docker Compose v2
- Terraform (Step 3) — a Vultr account is only needed if you want to actually apply
- Ansible (Step 4)

---

## Step 1 — Dockerfile for nginx

Build an image that serves `dist/` with nginx.

**Acceptance criteria**
- The image builds without errors.
- It is based on an official nginx image and serves `dist/` as the web root.

## Step 2 — Run locally with Docker Compose

Serve the site from your local Dockerfile, with the `dist/` folder mounted and a
working health check.

**Acceptance criteria**
- Site loads locally; navigation links and content render correctly.
- Editing a file under `dist/` and refreshing shows the change.
- `docker compose ps` reports the container as **healthy**.

## Step 3 — Provision a server with Terraform (Vultr, Debian 13)

Write Terraform that *can* create a small Debian 13 server on Vultr, with a
firewall allowing SSH (22) and HTTP (80). **You do not need to apply it.**

**Acceptance criteria**
- `terraform init` + `terraform validate` pass.
- The config defines a Debian 13 instance (smallest reasonable plan), a firewall
  for ports 22 + 80, and outputs the server's public IP.

## Step 4 — Configure & deploy with Ansible

Point Ansible at the server and automate everything: OS updates/upgrades, install
Docker + git + tooling, create `app/` in root's home **only if missing**, git
pull this project, and run it with Docker Compose.

**Acceptance criteria**
- `ansible-playbook --syntax-check playbook.yml` passes.
- After a run, the site is reachable from the public internet at `http://<server-ip>`.
- Re-running the playbook is **idempotent**.

---

## Definition of done

- ✅ Website is visible **from outside** (public IP, port 80).
- ✅ Website works without issues — links navigate, content renders.
- ✅ The container reports a **healthy** Docker Compose health check.
- ✅ Terraform validates; Ansible deploys end-to-end and is idempotent.

## How we evaluate

Clarity of your containerization, correct port/volume/health-check setup,
readable and idiomatic infrastructure-as-code, idempotent automation, sensible
handling of secrets, and your ability to explain the trade-offs behind each choice.

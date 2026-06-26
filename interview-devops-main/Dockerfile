# ============================================================================
# Step 1 — Dockerfile for nginx   (YOUR TASK — no solution is provided)
# ============================================================================
#
# Goal: build an image that serves the static website in ./dist using nginx.
#
# What we expect:
#   - Use an official nginx base image (a small variant is preferred, and explain why).
#   - Serve the contents of ./dist as the website root.
#   - Expose the HTTP port the server listens on.
#
# How we'll check:
#   - `docker build -t <your-tag> .` completes without errors.
#
# TODO: write your Dockerfile below.

FROM nginx:alpine 
#This option reduces the image size and will run faster as a result.(Alpine Linux)
RUN apk add --no-cache wget
#Step 2 — Docker Compose
COPY ./dist /usr/share/nginx/html
EXPOSE 80

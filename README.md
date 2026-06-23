<div align="center">
  <img src="https://gocart-gs.vercel.app/favicon.ico" width="56" height="56" alt="GoCart" />
  <h1 style="margin:8px 0">GoCart</h1>
  <p><strong>Open-source multi-vendor e‑commerce platform</strong> — Next.js, Tailwind CSS & Redux Toolkit</p>
  <p>
    <img src="https://img.shields.io/badge/version-0.1.0-blue?style=for-the-badge" alt="version" />
    <img src="https://img.shields.io/badge/license-MIT-green?style=for-the-badge" alt="license" />
    <img src="https://img.shields.io/badge/docker-ready-orange?style=for-the-badge" alt="docker" />
  </p>
</div>

---

## Table of Contents

- [Preview](#preview)
- [Features](#features)
- [Tech Stack](#tech-stack)
- [Quick Start](#quick-start)
- [Docker](#docker)
- [Helm / Kubernetes](#helm--kubernetes)
- [Environment Variables](#environment-variables)
- [Project Structure](#project-structure)
- [Troubleshooting](#troubleshooting)
- [Contributing](#contributing)
- [License](#license)

---

## Preview

Open the app in your browser after starting the server or port-forwarding your service:

- Local: http://localhost:3000
- Helm / Kubernetes (example): http://localhost:8800

## Features

- Multi-vendor marketplace with vendor dashboards
- Responsive storefront with product listing, product pages and cart
- Admin panel for platform management (stores, coupons, approvals)
- Product management, ratings, coupons and order summaries
- Analytics charts (Recharts) for store insights

## Tech Stack

- Next.js (App Router)
- React 19, Tailwind CSS, Redux Toolkit
- Prisma (ORM), Node.js 20
- Docker, Helm charts, Kubernetes

## Quick Start

Prerequisites: Node.js 18+ (Node 20 recommended), npm, Docker (optional), Helm & kubectl (optional)

Clone the repository:

```bash
git clone <repo-url>
cd gocart
```

Install dependencies:

```bash
npm ci
```

Run in development:

```bash
npm run dev
# Open http://localhost:3000
```

Build & start (production):

```bash
npm run build
npm start
# Open http://localhost:3000
```

## Docker

Build the production image:

```bash
docker build -t gocart:latest .
```

Run the container (map host port 3000 to container port 3000):

```bash
docker run --rm -p 3000:3000 gocart:latest
```

If you prefer a different host port, map like `-p 3001:3000`.

## Helm / Kubernetes

This repo includes a Helm chart in `gocart/` for deploying to Kubernetes.

Lint the chart:

```bash
helm lint ./gocart
```

Install the chart (use the bundled `values.yaml` or override):

```bash
helm install gocart ./gocart -f ./gocart/values.yaml
```

Find the service and port-forward it to view in the browser:

```bash
kubectl get svc
kubectl port-forward svc/<service-name> 8800:80
# Open http://localhost:8800
```

## Environment Variables

Copy `.env.example` to `.env.local` and customize:

```bash
cp .env.example .env.local
```

Key variables:

- `NEXT_PUBLIC_CURRENCY_SYMBOL` — UI currency symbol (default: `$`)
- `DATABASE_URL` — (optional) Prisma database connection string

Other environment variables may be required depending on your deployment and database configuration.

## Project Structure

- `app/` — Next.js application routes and pages
- `components/` — UI components used across the app
- `gocart/` — Helm chart and `values.yaml`
- `Dockerfile` — multi-stage production Docker build
- `prisma/` — Prisma schema and migrations

## Troubleshooting

- Docker build error copying `/app/public`: some repos don't include a top-level `public/` folder. Fixes:
  - Add an empty `public/` folder, or
  - Use the fixed `Dockerfile` (it omits copying `public/`).
- Empty data or missing pages: confirm required env vars and backend services (database, APIs) are configured.

## Contributing

Contributions are welcome — please review [CONTRIBUTING.md](CONTRIBUTING.md) and our [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) before opening PRs.

## License

This project is licensed under the MIT License — see [LICENSE.md](LICENSE.md).

## Acknowledgements

Built with ❤️ using Next.js, Tailwind CSS and the open-source community.

---

### Architecture (overview)

```mermaid
flowchart LR
  Browser --> NextJS[Next.js Frontend]
  NextJS --> API[API / Server Routes]
  API --> Prisma[Prisma ORM]
  Prisma --> DB[(Database)]
  NextJS --> CDN[Optional CDN]
  Kubernetes --> NextJS
```

---

If you'd like, I can add screenshots, CI badges, or a hosted demo link. Ping me which you'd prefer.

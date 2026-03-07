<h1 align="center">✨ PERN Stack Tutorial ✨</h1>

![Demo App](/frontend/public/screenshot-for-readme.png)

Highlights:

- 🌟 Tech stack: PERN + TailwindCSS + Daisy UI
- 🚀 Rate Limiting & Bot Detection
- 👌 Global state management with Zustand
- 🐞 Error handling both on the server and client
- ⭐ Deployment for FREE!
- ⏳ And much more!

### Setup .env file

```js
PORT=3000

PGUSER=...
PGPASSWORD=...
PGHOST=...
PGDATABASE=...

ARCJET_KEY=...
ARCJET_ENV=development
```

### Run the API

```shell
npm run dev
```

### Run the frontend

```shell
cd frontend
npm run dev
```

---

## CI/CD with Jenkins

This project includes a `Jenkinsfile` that defines a simple pipeline covering the following stages:

1. **Checkout** – pull code from GitHub.
2. **Test** – placeholder, there are no tests yet (you can add `npm test`).
3. **Build** – install dependencies and run the full build (`npm run build`).
4. **Deploy** – SSH to an EC2 host, update the repository, rebuild and restart the service.

### Configuration

1. **Jenkins job**: create a Pipeline job and point it to this repository. Use the `Jenkinsfile` from the repo.
2. **Credentials**: add an SSH key in Jenkins (example ID `ec2-ssh`) with access to your EC2 instance.
3. **Webhook**: add a GitHub webhook to `http://<jenkins-host>/github-webhook/` and enable the *push* event.
4. **Jenkinsfile variables**: update `DEPLOY_USER`, `DEPLOY_HOST` and `APP_DIR` to match your server.
5. **Server setup**: ensure Node.js (and optionally `pm2`) is installed on the EC2 instance and that the app directory is a git clone of this repo.

When a push occurs to GitHub the webhook triggers Jenkins automatically. The pipeline runs, builds, and deploys the latest changes.



# AppTemplate

This is a template for creating Phoenix applications with [Kamal](https://kamal-deploy.org/). It provides GitHub Actions for pushing Docker images and deploying your application.

Your application is expected to run a Sqlite instance and will be backed up to a Litestream bucket in S3. My apps are hosted on Hetzner, Kamal needs to know the IP address of the host machine. Additionally, we take advantage of the Swoosh dependency to send "forgot password emails" via Amazon SES. IF your app neither needs to send emails or doesn't have a database, you can remove these dependencies.

In order for everything to work correctly, you will need to set the following env variables:

- AWS_ACCESS_KEY="SES key"
- AWS_SECRET_KEY="SES secret"
- DATABASE_PATH="/app/data/db-name.db"
- DOCKER_REGISTRY_PASSWORD="Docker password"
- HETZNER_HOST="host IP address"
- HETZNER_SSH_PRIVATE_KEY="ssh key"
- LITESTREAM_ACCESS_KEY_ID="AWS S3 key"
- LITESTREAM_SECRET_ACCESS_KEY="AWS S3 secret"
- PHX_HOST="domain.com"
- REPLICA_URL="S3 URI for Litestream bucket"
- SECRET_KEY_BASE=`mix phx.gen.secret`

These variables will need to be set in your GitHub repos Settings for Actions secrets and variables.

Replace `app_template` with your application name generated with mix phx.new <app_name>.

- `rg app_template -l | xargs sed -i '' 's/app_template/<app_name>/g'`

## Authentication

If you need user authentication, follow [this](https://hexdocs.pm/phoenix/mix_phx_gen_auth.html) Phoenix guide. You can choose between routes based or LiveView authentication. Currently, this is easy as running `mix phx.gen.auth Accounts User users`.

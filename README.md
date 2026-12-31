# cnccraft-ci

Runs CI for a private repository. The source stays private: public logs show only step names and pass/fail, and full logs are uploaded encrypted (3 days).

Run it (the ref name is public; a commit SHA reveals less):

    gh workflow run ci.yml -f ref=main

Read the logs, from a clone of this repo:

    ./logs.sh <run-id>

The decryption key is expected at `~/.config/cnccraft-ci/logs-key.pem` (override with `CNCCRAFT_CI_KEY`). If it is lost, make a new pair and replace `logs.pem`:

    openssl req -x509 -newkey rsa:4096 -nodes -days 3650 -subj /CN=ci-logs -keyout ~/.config/cnccraft-ci/logs-key.pem -out logs.pem

Rules for changes:

- Manual trigger only.
- Every command that touches the source goes through `run.sh`.
- No caches, no plaintext artifacts, no releases or signing keys.

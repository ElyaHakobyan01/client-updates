from fastapi import FastAPI

app = FastAPI(title="client-updates")


@app.get("/health")
def health():
    return {"status": "ok"}


@app.post("/webhooks/github")
def github_webhook(payload: dict):
    # Week 5: validate signature, push the event onto SQS.
    return {"received": True}

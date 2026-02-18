def handle_stripe(event):
    print("Stripe event received:", event)
    return {"status": "ok"}

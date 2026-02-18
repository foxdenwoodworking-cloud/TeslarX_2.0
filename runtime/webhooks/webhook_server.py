from paypalWebhook import handle_paypal
from stripeWebhook import handle_stripe

STRIPE_ACTIVE = False  # dormant at launch

def dispatch(event):
    provider = event.get("provider")
    if provider == "paypal":
        return handle_paypal(event)
    if provider == "stripe" and STRIPE_ACTIVE:
        return handle_stripe(event)
    return {"status": "ignored"}

if __name__ == "__main__":
    print("Webhook Crown online.")
    # HTTP listener will be added later

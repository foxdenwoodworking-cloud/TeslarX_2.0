from revenue_store import store_event

def ingest(event):
    store_event(event)

if __name__ == "__main__":
    print("Revenue Crown online.")
    # HTTP listener will be added later

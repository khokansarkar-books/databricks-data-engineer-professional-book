"""Chapter 1, Step 2: generate the Meridian dataset (200 customers, 500 machines,
3,000 work-order changes, 20,200 telemetry events, 1,000 technician notes)."""
import csv, json, os, random, sys
from datetime import datetime, timedelta

# The book writes to the Unity Catalog volume. Pass another folder to test locally:
#   python setup/generate_data.py /tmp/landing
BASE = sys.argv[1] if len(sys.argv) > 1 and not sys.argv[1].startswith("-") else "/Volumes/workspace/meridian/landing"
random.seed(42)
START = datetime(2026, 11, 1)
REGIONS = ["North", "South", "East", "West"]
FAULTS = ["overheating", "leak", "sensor fault", "worn belt"]

def write_json(folder, name, rows):
    os.makedirs(f"{BASE}/{folder}", exist_ok=True)
    with open(f"{BASE}/{folder}/{name}.json", "w") as f:
        f.writelines(json.dumps(r) + "\n" for r in rows)

def write_csv(folder, rows):
    os.makedirs(f"{BASE}/{folder}", exist_ok=True)
    with open(f"{BASE}/{folder}/{folder}.csv", "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=rows[0].keys())
        w.writeheader()
        w.writerows(rows)

# 1. Customers: personal data for the security chapters
write_csv("customers", [
    {"customer_id": i, "name": f"Customer {i}", "email": f"customer{i}@example.com",
     "phone": f"555-01{i % 100:02d}", "region": random.choice(REGIONS)}
    for i in range(1, 201)])

# 2. Equipment installed at customer sites
write_csv("equipment", [
    {"equipment_id": i, "customer_id": random.randint(1, 200),
     "model": random.choice(["HX-100", "HX-200", "PM-10"])}
    for i in range(1, 501)])

# 3. Work orders: a change feed, as if captured from PostgreSQL
changes, seq = [], 0
for order_id in range(1, 1001):
    opened = START + timedelta(minutes=random.randint(0, 40000))
    row = {"order_id": order_id, "equipment_id": random.randint(1, 500)}
    for step, status in enumerate(["open", "assigned", "completed"]):
        seq += 1
        changes.append({**row, "status": status, "technician_id": random.randint(1, 40),
                        "op": "INSERT" if step == 0 else "UPDATE", "seq": seq,
                        "changed_at": (opened + timedelta(hours=6 * step)).isoformat()})
random.shuffle(changes)                          # changes arrive out of order
for n in range(3):
    write_json("work_orders_cdc", f"batch_{n}", changes[n::3])

# 4. Telemetry: a stream with late and duplicate events
events = []
for i in range(20000):
    t = START + timedelta(seconds=90 * i)
    late = random.random() < 0.02                # 2% arrive two hours late
    events.append({"event_id": i, "equipment_id": random.randint(1, 500),
                   "temperature_c": round(random.gauss(65, 8), 1),
                   "event_time": t.isoformat(),
                   "arrived_at": (t + timedelta(hours=2 if late else 0)).isoformat()})
events += random.sample(events, 200)             # 200 duplicate deliveries
events.sort(key=lambda e: e["arrived_at"])
for n in range(4):
    write_json("telemetry", f"part_{n}", events[n * 5050:(n + 1) * 5050])

# 5. Technician notes: JSON whose shape varies from row to row
notes = []
for order_id in range(1, 1001):
    body = {"summary": f"Found {random.choice(FAULTS)}"}
    if order_id % 3 == 0:
        body["parts"] = [{"sku": f"P-{random.randint(100, 199)}", "qty": random.randint(1, 3)}]
    if order_id % 7 == 0:
        body["follow_up"] = {"needed": True, "days": random.choice([7, 14, 30])}
    notes.append({"order_id": order_id, "note_json": json.dumps(body)})
write_json("tech_notes", "notes", notes)

print("Files written to", BASE)

import requests
import time
import re

SC_NO = "024.09.025"
URL = "https://www.neabilling.com/viewonline/viewonlineresult/"

DATE_RANGES = [
    ("01/01/2026", "2/27/2026"),
    ("01/01/2024", "12/31/2024"),
    ("01/01/2023", "12/31/2023"),
]

def check(consumer_id):
    for from_date, to_date in DATE_RANGES:
        for attempt in range(3):
            try:
                r = requests.post(URL, data={
                    "NEA_location": "238",
                    "sc_no": SC_NO,
                    "consumer_id": str(consumer_id),
                    "Fromdatepicker": from_date,
                    "Todatepicker": to_date
                }, timeout=15)
                if "Consumer Detail" in r.text:
                    name = re.search(r'Customer Name</td><td[^>]*>([^<]+)', r.text)
                    print(f"\n✅ FOUND! ID={consumer_id} | Name={name.group(1) if name else '?'}")
                    with open("found.txt", "w") as f:
                        f.write(f"SC: {SC_NO}\nConsumer ID: {consumer_id}\n")
                    return True
                break
            except Exception as e:
                print(f"⚠️  {consumer_id} attempt {attempt+1}/3: {e}")
                time.sleep(3)
    print(f"❌ {consumer_id}")
    return False

# 👇 ONLY change START and END here
START = 14850
END   = 15860

for i in range(START, END + 1):
    result = check(i)
    if result:
        print("🎉 Found! Stopping.")
        break
    time.sleep(0.2)
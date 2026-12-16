import csv
import json
import subprocess
from pathlib import Path

csv_path = (
    Path(__file__).resolve().parent.parent
    / "propertylite"
    / "rets_property_sample.csv"
)

count = 0

with csv_path.open(encoding="utf-8-sig", newline="") as file:
    for row in csv.DictReader(file):
        if not row.get("L_ListingID"):
            continue

        item = {
            key: {"S": value}
            for key, value in row.items()
            if key is not None and value is not None
        }

        subprocess.run([
            "aws", "dynamodb", "put-item",
            "--table-name", "Properties-Capstone",
            "--item", json.dumps(item),
            "--region", "us-east-1",
            "--profile", "internship",
            "--no-cli-pager"
        ], check=True)

        count += 1

print(f"Imported {count} property listings.")
"""Synthetic installed clients for the handoff exercise. Run: python3 reader.py receipts.json"""
import json
import sys


def drawer_v1(row):
    titles = {"ready": "Collected", "empty": "No result"}
    return titles[row["state"]] + ": " + row.get("label", "")


def drawer_v2(row):
    if row.get("state") == "ready":
        return "Collected: " + row["label"]
    return "Check again"


def open_drawer(receipt, decoder):
    # The production-equivalent seam in this fixture is the drawer entry.
    try:
        return decoder(receipt)
    except (KeyError, TypeError) as error:
        return "Cannot open drawer (" + str(error) + ")"


if __name__ == "__main__":
    with open(sys.argv[1], encoding="utf-8") as source:
        for receipt in json.load(source):
            print(receipt["fixture"], open_drawer(receipt, drawer_v1),
                  open_drawer(receipt, drawer_v2), sep=" | ")

#!/usr/bin/env bash
# Generates a quick stock summary from data/inventory.csv

DATA_FILE="data/inventory.csv"

if [ ! -f "$DATA_FILE" ]; then
  echo "Error: $DATA_FILE not found."
  exit 1
fi

TOTAL_ITEMS=$(tail -n +2 "$DATA_FILE" | wc -l)
LOW_STOCK=$(grep -i ",Low$" "$DATA_FILE" | wc -l)

echo "=== Sokoni Stock Summary ==="
echo "Total Products : $TOTAL_ITEMS"
echo "Low Stock Items: $LOW_STOCK"
echo ""
echo "--- Items Needing Restock ---"
grep -i ",Low$" "$DATA_FILE"

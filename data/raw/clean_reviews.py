
import csv
from pathlib import Path

# Locate the original and cleaned CSV files
folder = Path(__file__).parent

input_file = folder / "olist_order_reviews_dataset.csv"
output_file = folder / "olist_order_reviews_cleaned.csv"

total_rows = 0

# Read the original CSV and clean multiline text fields
with open(input_file, "r", encoding="utf-8-sig", newline="") as source:

    reader = csv.reader(source, delimiter=",", quotechar='"')

    with open(output_file, "w", encoding="utf-8", newline="") as destination:

        writer = csv.writer(
            destination,
            delimiter=",",
            quotechar='"',
            quoting=csv.QUOTE_MINIMAL
        )

        for row in reader:

            # Replace embedded line breaks with spaces
            cleaned_row = [
                value.replace("\r\n", " ").replace("\n", " ").replace("\r", " ")
                if isinstance(value, str) else value
                for value in row
            ]

            writer.writerow(cleaned_row)
            total_rows += 1

print("CSV cleaning completed!")
print("Total rows including header:", total_rows)
print("Cleaned file:", output_file)


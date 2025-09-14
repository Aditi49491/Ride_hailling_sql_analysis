import pandas as pd

try:
    # Load your original CSV files
    trips_df = pd.read_csv('trips.csv')
    trip_details_df = pd.read_csv('trip_details.csv')

    # Get the original number of rows for comparison
    original_rows = len(trip_details_df)

    # Get a list of all the valid trip IDs from the trips.csv file
    valid_trip_ids = trips_df['tripid'].unique()

    # Filter the trip_details DataFrame to keep only the rows
    # where the 'tripid' exists in the list of valid IDs
    cleaned_trip_details_df = trip_details_df[trip_details_df['tripid'].isin(valid_trip_ids)]

    # Get the new number of rows
    cleaned_rows = len(cleaned_trip_details_df)

    # Save the cleaned data to a new CSV file.
    cleaned_trip_details_df.to_csv('trip_details_cleaned.csv', index=False)

    print("Success! Created 'trip_details_cleaned.csv'")
    print(f"Original number of rows: {original_rows}")
    print(f"Number of rows in cleaned file: {cleaned_rows}")
    print(f"Number of invalid rows removed: {original_rows - cleaned_rows}")

except FileNotFoundError as e:
    print(f"Error: {e}. Make sure 'trips.csv' and 'trip_details.csv' are in the same folder as this script.")
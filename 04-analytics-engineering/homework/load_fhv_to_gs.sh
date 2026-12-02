#!/bin/bash

BUCKET="gs://kestra-snadbox-kestra"
FOLDER=${1:-fhv}
shift

for year in "$@"; do
	for month in {01..12}; do
    		file="${FOLDER}_tripdata_${year}-${month}.csv.gz"
    		url="https://github.com/DataTalksClub/nyc-tlc-data/releases/download/${FOLDER}/${file}"
    		echo "Processing file: $file"
    		curl -fsSL "$url" | gcloud storage cp - "${BUCKET}/${FOLDER}/${file}"
	done
done

gcloud storage ls -l "${BUCKET}/${FOLDER}/"
import tempfile
import shutil
import urllib.request
from google.cloud import storage

BUCKET_NAME = "kestra-snadbox-kestra"

client = storage.Client()
bucket = client.bucket(BUCKET_NAME)

files = [
    f'https://d37ci6vzurychx.cloudfront.net/trip-data/yellow_tripdata_2024-{i:02d}.parquet' for i in range(7, 13)]
print(files)

def copy_to_gcs(url: str):
    filename = url.split("/")[-1]
    blob = bucket.blob(f"{filename}")

    print(f"Sendinc {filename} directly to GCS...")
    with urllib.request.urlopen(url) as response:
        with tempfile.NamedTemporaryFile() as tmp_file:
            shutil.copyfileobj(response, tmp_file)
            tmp_file.seek(0)  
            blob.upload_from_file(tmp_file)

if __name__ == "__main__":
    for file_path in files:
        copy_to_gcs(file_path)

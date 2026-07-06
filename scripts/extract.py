import logging
from pathlib import Path
import time

import requests


class RawDataExtractor:
    def __init__(self, chunk_size: int = 1024 * 1024):
        self.chunk_size = chunk_size

    def download(self, url: str, output_path: Path) -> None:
        output_path.parent.mkdir(parents=True, exist_ok=True)
        if output_path.exists() and output_path.stat().st_size > 0:
            logging.info(
                "Raw file tersedia, download dilewati: %s (%.2f MB)",
                output_path,
                output_path.stat().st_size / 1024 / 1024,
            )
            return

        temporary_path = output_path.with_suffix(output_path.suffix + ".part")
        logging.info("Mengunduh %s ke %s", url, output_path)
        with requests.get(url, stream=True, timeout=120) as response:
            response.raise_for_status()
            with temporary_path.open("wb") as output:
                for chunk in response.iter_content(chunk_size=self.chunk_size):
                    if chunk:
                        output.write(chunk)
        temporary_path.replace(output_path)
        logging.info(
            "Download selesai: %s (%.2f MB)",
            output_path,
            output_path.stat().st_size / 1024 / 1024,
        )

    def run(
        self,
        data_url: str,
        taxi_path: Path,
        zone_url: str,
        zone_path: Path,
    ) -> None:
        started = time.monotonic()
        logging.info("Extract source taxi: %s", data_url)
        logging.info("Extract source zone: %s", zone_url)
        self.download(data_url, taxi_path)
        self.download(zone_url, zone_path)
        logging.info(
            "Extract output taxi: %s | size=%.2f MB",
            taxi_path,
            taxi_path.stat().st_size / 1024 / 1024,
        )
        logging.info(
            "Extract output zone: %s | size=%.4f MB",
            zone_path,
            zone_path.stat().st_size / 1024 / 1024,
        )
        logging.info(
            "Extract completed in %.3f seconds", time.monotonic() - started
        )

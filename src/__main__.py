import argparse
import time

def parse_args() -> argparse.Namespace:
	parser = argparse.ArgumentParser()

if __name__ == "__main__":
	start_time = time.time()
	# Execution
	end_time = time.time()
	print(f"Execution time: {(end_time - start_time) / 60:.2f} minutes")

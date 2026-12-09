from llm_sdk import Small_LLM_Model
import argparse
import time

def parse_arguments() -> argparse.Namespace:
	parser = argparse.ArgumentParser()
	parser.add_argument(
		"--functions_definition",
		type=str,
        default="data/input/functions_definition.json",
        help="Path to JSON file containing the functions definitions."
    )
	parser.add_argument(
		"--input",
		type=str,
		default="data/input/function_calling_tests.json",
		help="Path to JSON file containing the prompts."
    )
	parser.add_argument(
		"--output",
		type=str,
		default="data/output/function_calls.json",
		help="Path to JSON output file."
    )
	return parser.parse_args()

if __name__ == "__main__":
	start_time = time.time()
	arguments = parse_arguments()
	llm_model = Small_LLM_Model()
	end_time = time.time()
	print(f"Execution time: {(end_time - start_time) / 60:.2f} minutes")

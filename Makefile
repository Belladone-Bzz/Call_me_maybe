#school VENV_PATH=/goinfre/<user>/venv
VENV_PATH=/home/marine/Documents/venv

FLAGS=VIRTUAL_ENV=$(VENV_PATH) UV_PROJECT_ENVIRONMENT=$(VENV_PATH)

run: install
	clear
	$(FLAGS) uv run python -m src \
	--functions_definition data/input/functions_definition.json \
	--input data/input/function_calling_tests.json \
	--output data/output/function_calls.json

add:
	$(FLAGS) uv add accelerate

install:
	$(FLAGS) uv sync

debug: install
	$(FLAGS) uv run python -m pdb -m src\
	--functions_definition data/input/functions_definition.json \
	--input data/input/function_calling_tests.json \
	--output data/output/function_calling_results.json

clean:
	rm -rf $(CACHE)
	find ./$(PROJECT) | grep -E "(__pycache__|\.pyc$$)" | xargs rm -rf

fclean: clean
	rm -rf $(VENV_PATH)

lint: install
	source $(VENV_PATH)/bin/activate\
	&& flake8 .\
	&& mypy . --warn-return-any --warn-unused-ignores --ignore-missing-imports\
		--disallow-untyped-defs --check-untyped-defs

lint-strict: install
	source $(VENV_PATH)/bin/activate\
	&& flake8 .\
	&& mypy --strict .

.PHONY = run add install debug clean fclean lint lint-strict

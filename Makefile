.PHONY: install test lint dashboard serve docker-build clean

install:
	pip install -e ".[dev]"

test:
	pytest

lint:
	ruff check agentic_os tests

dashboard:
	cd dashboard && npm install && npm run dev

serve:
	agentic-os serve

docker-build:
	docker build -t agentic-os .

clean:
	rm -rf build dist *.egg-info .pytest_cache .ruff_cache agentic_os.egg-info

# ---- Code Formatting ----
format:
	black app tests
	ruff check app tests --fix

# ---- Linting Only ----
lint:
	ruff check app tests

# ---- Run FastAPI App ----
run:
	uvicorn app.main:app --reload

# ---- Run Tests ----
test:
	pytest -q

# ---- Build Docker Image ----
docker-build:
	docker build -t mlops-fastapi .

# ---- Run Docker Container ----
docker-run:
	docker run -p 8000:8000 mlops-fastapi

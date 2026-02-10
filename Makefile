run:
	docker run -p 8000:8000 -d --env-file .env -v logs:/app/storage/logs --name lara-logs lara-logs:latest

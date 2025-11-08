dcbuild:
	docker compose -f local.yml up --build -d --remove-orphans

dcup:
	docker compose -f local.yml up -d

dcdown:
	docker compose -f local.yml down

dcshow-logs:
	docker compose -f local.yml logs

dcshow-logs-api:
	docker compose -f local.yml logs api

dcmakemigrations:
	docker compose -f local.yml run --rm api python manage.py makemigrations

dcmigrate:
	docker compose -f local.yml run --rm api python manage.py migrate

dccollectstatic:
	docker compose -f local.yml run --rm api python manage.py collectstatic --no-input --clear

dcsuperuser:
	docker compose -f local.yml run --rm api python manage.py createsuperuser

dcdown-v:
	docker compose -f local.yml down -v

dcvolume:
	docker volume inspect src_local_postgres_data

dcauthors-db:
	docker compose -f local.yml exec postgres psql --username=alphaogilo --dbname=authors-live

dcflake8:
	docker compose -f local.yml exec api flake8 .

dcblack-check:
	docker compose -f local.yml exec api black --check --exclude=migrations .

dcblack-diff:
	docker compose -f local.yml exec api black --diff --exclude=migrations .

dcblack:
	docker compose -f local.yml exec api black --exclude=migrations .

dcisort-check:
	docker compose -f local.yml exec api isort . --check-only --skip venv --skip migrations

dcisort-diff:
	docker compose -f local.yml exec api isort . --diff --skip venv --skip migrations

dcisort:
	docker compose -f local.yml exec api isort . --skip venv --skip migrations

dcsearchindex:
	docker compose -f local.yml exec api python manage.py search_index --create

dcsrchndxpopulate:
	docker compose -f local.yml exec api python manage.py search_index --populate

dcsrchndxrebuild:
	docker compose -f local.yml exec api python manage.py search_index --rebuild

dcpytest:
	docker compose -f local.yml run --rm api pytest -p no:warnings --cov=. -v

dcpytestww:
	docker compose -f local.yml run --rm api pytest -p no:warnings --cov=. --cov-report html

dcheckdeploy:
	docker compose -f local.yml run --rm api python manage.py check --deploy
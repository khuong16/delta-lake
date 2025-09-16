DELTA_LAKE_COMPOSE_FILE=./docker-compose.yaml
AIRFLOW_COMPOSE_FILE=./airflow/docker-compose.yaml
AIRFLOW_LOCAL_COMPOSE_FILE=./airflow/docker-compose-local.yaml

##################### Airflow #####################
### This is using for both Delta Lake and Airflow

# Start PostgreSQL
up-postgres:
	docker compose -f $(DELTA_LAKE_COMPOSE_FILE) up -d postgres

# Stop PostgreSQL
stop-postgres:
	docker compose -f $(DELTA_LAKE_COMPOSE_FILE) stop postgres


##################### Delta Lake #####################

# Start Delta Lake after PostgreSQL
up-delta:
	docker compose -f $(DELTA_LAKE_COMPOSE_FILE) up -d

# Stop Delta Lake
stop-delta:
	docker compose -f $(DELTA_LAKE_COMPOSE_FILE) down

# Shut down Delta Lake
down-delta:
	docker compose -f $(DELTA_LAKE_COMPOSE_FILE) down --volumes


##################### Airflow #####################

# Start Airflow after PostgreSQL
up-airflow: up-postgres
	docker compose --env-file ./airflow/.env -f $(AIRFLOW_COMPOSE_FILE) up -d

# Stop Airflow
stop-airflow:
	docker compose -f $(AIRFLOW_COMPOSE_FILE) down

# Shut down Airflow
down-airflow:
	docker compose -f $(AIRFLOW_COMPOSE_FILE) down --volumes

rebuild-airflow:
	docker compose -f $(AIRFLOW_COMPOSE_FILE) up -d --build


##################### Airflow local #####################

# Start Airflow local after PostgreSQL
up-airflow-local: up-postgres
	docker compose --env-file ./airflow/.env -f $(AIRFLOW_LOCAL_COMPOSE_FILE) up -d

# Stop Airflow
stop-airflow-local:
	docker compose -f $(AIRFLOW_LOCAL_COMPOSE_FILE) down

# Shut down Airflow
down-airflow-local:
	docker compose -f $(AIRFLOW_LOCAL_COMPOSE_FILE) down --volumes

rebuild-airflow-local:
	docker compose -f $(AIRFLOW_LOCAL_COMPOSE_FILE) up -d --build


##################### dbt #####################

# Start dbt
up-dbt:
	docker compose -f $(DELTA_LAKE_COMPOSE_FILE) up -d dbt

rebuild-dbt:
	docker compose -f $(DELTA_LAKE_COMPOSE_FILE) up -d --build dbt

# attach dbt container
attach-dbt:
	docker exec -it dbt bash

# Stop dbt
stop-dbt:
	docker compose -f $(DELTA_LAKE_COMPOSE_FILE) stop dbt
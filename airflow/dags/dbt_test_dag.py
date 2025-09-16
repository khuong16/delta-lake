from datetime import datetime

from cosmos import DbtDag, ProjectConfig, ProfileConfig


project_path = '/opt/airflow/dbt/projects/delta_sample'
profile_file_path = '/opt/airflow/.dbt/profiles.yml'

dbt_profile_example = DbtDag(
    # dbt/cosmos-specific parameters
    project_config=ProjectConfig(project_path),
    profile_config=ProfileConfig(
        
        profile_name="delta_lake",
        target_name="dev",
        profiles_yml_filepath=profile_file_path,
    ),
    # normal dag parameters
    schedule_interval="@daily",
    start_date=datetime(2023, 1, 1),
    catchup=False,
    dag_id="dbt_test_dag",
    tags=["dbt"],
)
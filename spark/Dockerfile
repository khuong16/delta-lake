# Start from the Bitnami Spark image
FROM bitnami/spark:3.5.2

# Install necessary dependencies
USER root
RUN apt-get update && apt-get install -y curl

# Install Delta Spark extension version 3.2.1 (compatible with Spark 3.2.x and Scala 2.12)
RUN curl -o /opt/bitnami/spark/jars/delta-spark_2.12-3.2.1.jar \
    https://repo1.maven.org/maven2/io/delta/delta-spark_2.12/3.2.1/delta-spark_2.12-3.2.1.jar && \
    chown 1001 /opt/bitnami/spark/jars/delta-spark_2.12-3.2.1.jar

# Install Delta Storage version 3.2.1 (compatible with Delta 3.2.x)
RUN curl -o /opt/bitnami/spark/jars/delta-storage-3.2.1.jar \
    https://repo1.maven.org/maven2/io/delta/delta-storage/3.2.1/delta-storage-3.2.1.jar && \
    chown 1001 /opt/bitnami/spark/jars/delta-storage-3.2.1.jar

# Configure Spark to use Delta and MinIO
COPY ./spark-defaults.conf /opt/bitnami/spark/conf/

# Switch back to the default Bitnami Spark user
USER 1001

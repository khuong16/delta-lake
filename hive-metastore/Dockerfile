# Base image for Hive
FROM apache/hive:4.0.0

USER root

# Install curl
RUN apt-get update && apt-get install -y curl

# Set environment variables
ENV HIVE_HOME=/opt/hive \
    POSTGRESQL_JAR_VERSION=42.7.3 \
    HADOOP_AWS_JAR_VERSION=3.3.4 \
    AWS_JAVA_SDK_BUNDLE_VERSION=1.12.262 \
    SERVICE_NAME=metastore \
    DB_DRIVER=postgres

# Download and add the PostgreSQL JDBC driver to Hive classpath
RUN curl -o $HIVE_HOME/lib/postgresql-${POSTGRESQL_JAR_VERSION}.jar \
    https://jdbc.postgresql.org/download/postgresql-${POSTGRESQL_JAR_VERSION}.jar && \
    chmod 644 $HIVE_HOME/lib/postgresql-${POSTGRESQL_JAR_VERSION}.jar

# Download and add the Hadoop AWS JAR to Hive classpath
RUN curl -o $HIVE_HOME/lib/hadoop-aws-${HADOOP_AWS_JAR_VERSION}.jar \
    https://repo1.maven.org/maven2/org/apache/hadoop/hadoop-aws/${HADOOP_AWS_JAR_VERSION}/hadoop-aws-${HADOOP_AWS_JAR_VERSION}.jar && \
    chmod 644 $HIVE_HOME/lib/hadoop-aws-${HADOOP_AWS_JAR_VERSION}.jar

# Download and add the AWS Java SDK bundle to Hive classpath
RUN curl -o $HIVE_HOME/lib/aws-java-sdk-bundle-${AWS_JAVA_SDK_BUNDLE_VERSION}.jar \
    https://repo1.maven.org/maven2/com/amazonaws/aws-java-sdk-bundle/${AWS_JAVA_SDK_BUNDLE_VERSION}/aws-java-sdk-bundle-${AWS_JAVA_SDK_BUNDLE_VERSION}.jar && \
    chmod 644 $HIVE_HOME/lib/aws-java-sdk-bundle-${AWS_JAVA_SDK_BUNDLE_VERSION}.jar


USER hive
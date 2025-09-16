FROM bitnami/spark:3.5.2

USER root
RUN apt-get update && apt-get install -y curl

RUN curl -o /opt/bitnami/spark/jars/hadoop-aws-3.3.4.jar \
    https://repo1.maven.org/maven2/org/apache/hadoop/hadoop-aws/3.3.4/hadoop-aws-3.3.4.jar

RUN curl -o /opt/bitnami/spark/jars/aws-java-sdk-bundle-1.12.262.jar \
    https://repo1.maven.org/maven2/com/amazonaws/aws-java-sdk-bundle/1.12.262/aws-java-sdk-bundle-1.12.262.jar

RUN curl -o /opt/bitnami/spark/jars/delta-spark_2.12-3.2.1.jar \
    https://repo1.maven.org/maven2/io/delta/delta-spark_2.12/3.2.1/delta-spark_2.12-3.2.1.jar

RUN curl -o /opt/bitnami/spark/jars/delta-storage-3.2.1.jar \
    https://repo1.maven.org/maven2/io/delta/delta-storage/3.2.1/delta-storage-3.2.1.jar

RUN curl -o /opt/bitnami/spark/jars/spark-excel_2.12-3.5.1_0.20.4.jar \
    https://repo1.maven.org/maven2/com/crealytics/spark-excel_2.12/3.5.1_0.20.4/spark-excel_2.12-3.5.1_0.20.4.jar

# Install Jupyter Notebook and necessary packages
RUN pip install jupyterlab py4j==0.10.9.7

RUN mkdir -p /opt/workspace && chown -R 1001 /opt/workspace

RUN ipython profile create &&\
    echo "c.IPKernelApp.capture_fd_output = False" >> \
        "/.ipython/profile_default/ipython_kernel_config.py"

RUN mkdir -p /opt/workspace && \
    mkdir -p /.jupyter && \
    chown -R 1001 /opt/workspace && \
    chown -R 1001 /.ipython && \
    chown -R 1001 /.jupyter && \
    chown -R 1001 /.local



USER 1001

# Set the default working directory
WORKDIR /opt/workspace

# Open port for Jupyter Notebook
EXPOSE 8888

# Run Jupyter Notebook
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root", "--NotebookApp.token=''", "--NotebookApp.password=''"]
export JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64
export PATH=$JAVA_HOME/bin:$PATH
export HADOOP_CONF_DIR=/usr/local/hadoop/etc/hadoop
export SPARK_CONF_DIR=$HOME/spark-conf
export SPARK_LOCAL_IP=127.0.0.1
source $HOME/projets_spark/venv_spark/bin/activate
echo "Env Spark+Hive pret : $(java -version 2>&1 | head -1) | $(python --version)"

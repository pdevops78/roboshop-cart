source /data/secrets.txt
cat /data/secrets.txt
echo
env

if [ -z "${REDIS_HOST}" ]; then
  echo "Environment variable is missing"
  exit 1;
fi

if [ -z "${CATALOGUE_HOST}" ]; then
   echo "Environment variable is missing"
   exit 1;
fi

if [ -z "${CATALOGUE_PORT}" ]; then
  echo "Environment variable is missing"
  exit 1;
fi

node /app/server.js
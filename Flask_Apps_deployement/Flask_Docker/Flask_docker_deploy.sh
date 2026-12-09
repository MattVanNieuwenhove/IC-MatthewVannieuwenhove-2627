set -e

#variables
REPO_URL="https://github.com/MattVanNieuwenhove/IC-Flask-MatthewVannieuwenhove.git"
APP_DIR="Flask_login_docker"
IMAGE_NAME="flask_app_docker"
CONTAINER_NAME="Flask_login"
APP_PORT="5050"
HOST_DB_DIR="/home/cisco/Flask_login_docker/Flask_login"
CONTAINER_DB_DIR="/app/Flask_Login/Flask_login"

#remove older folders before pulling new ones
sudo rm -rf "$APP_DIR"
#cloning app from github
echo "Downloading Application"
git clone "$REPO_URL" "$APP_DIR"
echo "Download comlete."

#creating dockerfile
cd "$APP_DIR"
echo "Creating Dockerfile."
cat > Dockerfile <<'EOF'
FROM python:3.12-slim
WORKDIR /app/Flask_Login
COPY . .

RUN if [ -f requirements.txt] ; then \
        pip install --no-cache-dir -r requirements.txt; \
    else \
        pip install --no-cache-dir flask; \
        pip install --no-cache-dir cryptography; \
    fi

EXPOSE 5050

CMD ["python", "flask_app_login.py"]
EOF

#building image
echo "Building Docker Image."
sudo docker build -t "$IMAGE_NAME" . 

#starting image
echo "Starting Docker Image."
sudo docker run -d \
    --name "$CONTAINER_NAME" \
    -p "$APP_PORT:5050" \
    -v "$HOST_DB_DIR:$CONTAINER_DB_DIR" \
    "$IMAGE_NAME"

echo "Deployment done."

sudo docker ps --filter "name=$CONTAINER_NAME"
echo "port 5050"


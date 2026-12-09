set -e 

#Variables
REPO_URL="https://github.com/MattVanNieuwenhove/IC-Flask-MatthewVannieuwenhove.git"
APP_DIR="Flask_login"
VENV_DIR=".Flask_login_venv"

#Creating venv
echo "Creating python venv."
python3 -m venv "$VENV_DIR"

#Enable venv
echo "Enabling python venv."
source "$VENV_DIR/bin/activate"

#pip
echo "upgrading python pip."
python -m pip install --upgrade pip

#Github pull
echo "Pulling files from Github."
#remove older folders before pulling new ones
rm -rf "$APP_DIR"
git clone "$REPO_URL" "$APP_DIR"

#Enter application
cd "$APP_DIR"

#installing dependencies
# If an application needs multiple requirements or share dependencies with other applications. A requirements.txt file can be 
# created with all dependencies mentionned inside. Instead of calling the dependencies one by one you can call the text file. 
# python -m pip install -r requirements.txt
#
echo "Installing dependencies."
python -m pip install flask
python -m pip install cryptography

#Start application, log and save process ID
# 2>1& & remove empty spaces in log files.
echo "starting application."
nohup python Flask_login/flask_app_login.py > flask_app_login.log 2>&1 &
echo $! > flask_app_login.pid

#deactivate venv
deactivate

echo "Deployment complete."
echo "Apllicaiton port: 5050, Proccess ID: $(cat flask_app_login.pid), Log File: flask_app_login.log"






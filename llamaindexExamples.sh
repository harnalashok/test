#!/bin/bash

# cd ~/
# rm llamaindexExamples.sh
# wget -Nc https://raw.githubusercontent.com/harnalashok/test/refs/heads/main/llamaindexExamples.sh
# bash llamaindexExamples.sh

#sudo sh -c 'echo "185.199.111.133 raw.githubusercontent.com" >> /etc/hosts'

#################
# langchain & langraph
#################
password="ashok"
export password="ashok"
echo " "
echo " "
echo "Installing langchain and langraph.."
  sleep 3
# Activate python environment at 'langchain'
#  for installing langchain and llama-index
# Does python3.12 exist? If not install
if ! command -v python3.12 >/dev/null 2>&1; then
  echo $password | sudo -S apt update
  echo $password | sudo -S apt install -y software-properties-common
  echo $password | sudo -S add-apt-repository -y ppa:deadsnakes/ppa
  echo $password | sudo -S apt update
  echo $password | sudo -S apt install -y python3.12 python3.12-venv python3.12-dev
fi
##############
# Create python virtual env
##############
rm -rf /home/$USER/langchain
rm activate_langchain_venv.sh
#python3 -m venv /home/$USER/langchain
python3.12 -m venv /home/$USER/langchain
source /home/$USER/langchain/bin/activate
# 1.6 Essentials software
pip install --upgrade pip
pip install spyder numpy scipy pandas matplotlib sympy cython
pip install jupyterlab
pip install ipython
pip install notebook
pip install -U streamlit
# Required for spyder:
echo $password | sudo -S apt install pyqt5-dev-tools -y
# Huggingface and llama.cpp related
pip install -U huggingface_hub
# To connect to postgresql
pip install psycopg2-binary  psycopg2

# Create script to activate 'langchain' env
echo "echo 'To activate langchain+llamaIndex virtual envs, activate as:' "  >  /home/$USER/activate_langchain_venv.sh
echo "echo '         source /home/$USER/langchain/bin/activate' "          >>  /home/$USER/activate_langchain_venv.sh
echo "echo 'Or, as:  . activate_langchain_venv.sh' "                       >>  /home/$USER/activate_langchain_venv.sh
echo "echo '(Note the change in prompt after activating)' "                >>  /home/$USER/activate_langchain_venv.sh
echo "echo '(To deactivate, just enter the command: deactivate)' "         >>  /home/$USER/activate_langchain_venv.sh
echo "source /home/$USER/langchain/bin/activate"                           >>  /home/$USER/activate_langchain_venv.sh
echo "cd /home/$USER/lprojects"                                            >>  /home/$USER/activate_langchain_venv.sh

chmod +x /home/$USER/*.sh
sleep 2
cp /home/$USER/activate_langchain_venv.sh  /home/$USER/start/activate_langchain_venv.sh
cp /home/$USER/activate_langchain_venv.sh  /home/$USER/stop/activate_langchain_venv.sh
source /home/$USER/langchain/bin/activate
pip install -U langchain
pip install -U langchain-openai
pip install -U langchain-ollama
pip install -U langchain-community
pip install -U langchain-classic
pip install -U langchain-experimental
pip install -U langgraph
pip install -U "langserve[all]"
pip install -U langchain-cli
pip install -U unstructured
pip install -U unstructured[md]
pip install llama-index llama-index-experimental pandas
pip install llama-index-vector-stores-qdrant
#################
# llamaindex
# To be installed ONLY in langchain virtual env
#################
# 1.0 LLamaindex install 
# Mostly openai related
echo "Installing llama-index"
echo "  "
pip install llama-index
# 1,1 Ollama, huggingface and localai (openailike) oriented
pip install --upgrade transformers
pip install -U llama-index-core llama-index-readers-file llama-index-llms-ollama llama-index-embeddings-ollama llama-index-embeddings-huggingface llama-index-llms-openai-like llama-index-vector-stores-faiss 
pip install -U llama-index-readers-file llama-index-embeddings-fastembed
# Needed inspite of code repeated above
pip install --upgrade transformers
# 1.2 Vector stores
pip install -U faiss-cpu
pip install -U qdrant-client llama-index-vector-stores-chroma 
pip install -U llama-index-vector-stores-qdrant fastembed
pip install -U llama-index-vector-stores-postgres
pip install llama-index-graph-stores-neo4j
# 1.3 Web access site
pip install tavily-python
# 1.4 Yahoo finance data
pip install yfinance
# 1.5 For groq, together, mistralAI access
pip install llama-index-llms-groq
pip install llama-index-llms-together
pip install llama-index-llms-mistralai
pip install llama-index-llms-openrouter
# Install deepeval evaluation system
pip install -U deepeval
pip install  llama-index-experimental
pip install polars
pip install pyvis
echo "langchain_installed.txt" > /home/$USER/langchain_installed.txt
sleep 3
chmod +x /home/$USER/*.sh
chmod +x /home/$USER/start/*.sh
chmod +x /home/$USER/stop/*.sh

#################

cd ~/   
echo "  "
echo "   "
echo "Installing llamaindexExamples"
sleep 3
rm -rf /home/$USER/Documents/llamaindex
rm -rf /home/$USER/Documents/llamaindexExamples
mkdir -p /home/$USER/Documents/llamaindexExamples
cd /home/$USER/Documents/llamaindexExamples
git init
git remote add origin https://github.com/harnalashok/LLMs.git
git sparse-checkout init --cone
git sparse-checkout set llamaindex
git pull origin main
find . -maxdepth 1 ! -name "llamaindex" ! -name "." ! -name ".." -delete
cd /home/$USER/Documents
mkdir llamaindex
cd llamaindex
mv /home/$USER/Documents/llamaindexExamples/llamaindex/* .
rm -rf /home/$USER/Documents/llamaindexExamples
cd /home/$USER
echo "Populating lprojects"
rm -rf /home/$USER/lprojects
mkdir /home/$USER/lprojects
mkdir /home/$USER/lprojects/txt_files
mkdir /home/$USER/lprojects/md_files
mkdir /home/$USER/lprojects/md_files1
mkdir /home/$USER/lprojects/pg
mkdir /home/$USER/lprojects/pdf
mkdir /home/$USER/lprojects/csv
mkdir /home/$USER/lprojects/md_files_sample

cp /home/$USER/Documents/llamaindex/data/*.pdf                   /home/$USER/lprojects/pdf
cp /home/$USER/Documents/llamaindex/data/*.csv                   /home/$USER/lprojects/csv
cp -r /home/$USER/Documents/llamaindex/revised14042026/txt_files/*  /home/$USER/lprojects/txt_files/
cp /home/$USER/Documents/llamaindex/revised14042026/*            /home/$USER/lprojects/
cp /home/$USER/Documents/llamaindex/data/customers-100.csv	     /home/$USER/lprojects/
cp /home/$USER/Documents/llamaindex/data/md_files/*.md           /home/$USER/lprojects/md_files/
cp /home/$USER/Documents/llamaindex/postgresql/*.md              /home/$USER/lprojects/md_files1/
cp /home/$USER/Documents/llamaindex/postgresql/*.ipynb           /home/$USER/lprojects/pg
cp /home/$USER/Documents/llamaindex/postgresql_SQL/*.py          /home/$USER/lprojects/pg 
cd /home/$USER/lprojects/md_files/
cp SCorder1.md  Scorder2.md  SCorder4.md                         /home/$USER/lprojects/md_files_sample/
cd /home/$USER
  
  ############################33

# bigdata server tehran shatel
# ip:
# 62.60.214.121
# pass:
# X053B1vqhR
# username:
# root
#####################################################
apt update
apt upgrade

sudo apt install wget -y
wget https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh
chmod +x Miniconda3-latest-Linux-x86_64.sh
./Miniconda3-latest-Linux-x86_64.sh

# Initialize conda for your shell
~/miniconda3/bin/conda init bash

# Reload your shell
source ~/.bashrc

sudo apt install -y openjdk-11-jdk

conda tos accept --override-channels --channel https://repo.anaconda.com/pkgs/main
conda tos accept --override-channels --channel https://repo.anaconda.com/pkgs/r

conda create -n ember_env python=3.10 -y
conda activate ember_env
pip install pyspark==3.4.1 pandas numpy scikit-learn pyarrow fastparquet tqdm

curl -L -o ./ember-2018-v2-features.zip  https://www.kaggle.com/api/v1/datasets/download/dhoogla/ember-2018-v2-features
sudo apt install unzip
unzip ember-2018-v2-features.zip
mv test_ember_2018_v2_features.parquet test.parquet

vim ember_mapreduce_ig.py
################################# change SAMPLE_SIZE
python ember_mapreduce_ig.py

####################################################################################
####################################################################################

conda create -n bigdata python=3.10 -y
conda activate bigdata
pip install pyspark pandas numpy scikit-learn pyarrow

vim ember.py
##################### code, change train and test dataset path
python3 ember.py
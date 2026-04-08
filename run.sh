#!/bin/bash

# Source conda so the script knows how to activate environments
source $HOME/miniconda3/etc/profile.d/conda.sh

# Navigate to the project folder
cd ~/Projects/FeniCSx_Script

# Activate the environment and run the python script
echo "Starting simulation..."
conda activate fenicsx-env
python curved_tetrahedron_analysis.py
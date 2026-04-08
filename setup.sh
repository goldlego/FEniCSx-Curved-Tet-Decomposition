#!/bin/bash

echo "Starting automated FEniCSx setup..."

# 1. Download and install Miniconda silently (-b flag means no prompts)
echo "Downloading Miniconda..."
wget -q https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh -O miniconda.sh
echo "Installing Miniconda..."
bash miniconda.sh -b -p $HOME/miniconda3
rm miniconda.sh

# 2. Hook Conda into the current script and initialize it for future terminal sessions
source $HOME/miniconda3/etc/profile.d/conda.sh
conda init bash

# 3. Create the FEniCSx environment
echo "Building the FEniCSx environment (this will take a few minutes)..."
conda create -n fenicsx-env -c conda-forge fenics-dolfinx=0.7.0 mpi4py numpy matplotlib pyvista gmsh petsc4py -y

# 4. Create the project directory
echo "Creating project folder at ~/Projects/FeniCSx_Script..."
mkdir -p ~/Projects/FeniCSx_Script

echo "========================================================================"
echo "Setup is completely finished!"
echo "IMPORTANT: Please CLOSE this Ubuntu terminal and open a new one."
echo "========================================================================"rm
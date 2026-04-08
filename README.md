Curved Tetrahedron to Hexahedron Decomposition

This repository contains the FEniCSx implementation of a novel decomposition method for converting curved tetrahedra into four hexahedral elements, applied to solving the Poisson equation for heat conduction in a heat sink.

Prerequisites

This simulation utilizes FEniCSx, which requires complex C++ libraries (PETSc, MPI) that are not natively supported on Windows.

To run this on Windows 11, you must use Windows Subsystem for Linux (WSL).

Step 1: Install WSL (Windows 11)

If you do not already have WSL installed on your Windows machine, follow these steps:

Click the Windows Start button, type PowerShell, right-click it, and select "Run as Administrator".

Run the following command:

wsl --install


Let the installation complete, and then Restart your computer.

After restarting, a terminal window will open automatically (or you can open the Ubuntu app from the Start menu). It will prompt you to create a UNIX username and password.

Step 2: Clone this Repository

Once you are inside your Ubuntu Linux terminal, download this code to your machine:

Create a project directory (optional, but recommended):

mkdir -p ~/Projects
cd ~/Projects


Clone the repository (Replace <your-repo-url> with the actual GitHub URL):

git clone <your-repo-url> FeniCSx_Script
cd FeniCSx_Script


Step 3: Install Conda & Dependencies

This repository includes an automated setup script that will download Miniconda, initialize it, and build the required FEniCSx 0.7.0 environment.

Run the setup script:

./setup.sh


(Note: This will take a few minutes as it downloads large C++ libraries).

CRITICAL: Once the script finishes, you MUST close the Ubuntu terminal completely and open a new one for the Conda commands to become active.

Step 4: Run the Simulation

Whenever you want to run the simulation or test new code changes, follow these steps:

Open your Ubuntu terminal and navigate to the project folder:

cd ~/Projects/FeniCSx_Script


Run the simulation script:

./run.sh


Output

The script will output convergence data to the terminal and automatically generate 3D plots of the heat sink mesh and temperature gradients.

Note: The generated mesh data (.xdmf, .h5) and plot images are intentionally ignored by .gitignore to prevent bloating the repository.
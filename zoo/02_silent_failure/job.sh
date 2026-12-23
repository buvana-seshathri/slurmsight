#!/bin/bash

#SBATCH --time=00:01:00
#SBATCH --mem=100M
#SBATCH --job-name=command_not_found

aligngenome
echo $?

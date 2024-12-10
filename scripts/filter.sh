#!/bin/bash
#SBATCH --account=p32531
#SBATCH --partition=normal
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1 # core
#SBATCH --mem=30G
#SBATCH --time=48:00:00
#SBATCH --mail-user=mandicai2028@u.northwestern.edu
#SBATCH --mail-type=ALL
#SBATCH --output=ai_framing_filtering.log

module load R/4.4.0
R --vanilla -e "source('process-scraped.R')" # vanilla makes sure user-specific R settings are ignored, and that there is no saving or restoring of workspaces - helps with segmentation fault / memory error

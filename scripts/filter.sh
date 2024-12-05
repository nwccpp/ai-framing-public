#!/bin/bash
#SBATCH --account=p32531
#SBATCH --partition=short
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1 # core
#SBATCH --mem=5G
#SBATCH --time=04:00:00
#SBATCH --mail-user=mandicai2028@u.northwestern.edu
#SBATCH --mail-type=ALL
#SBATCH --output=ai_framing_filtering.log

module load R/4.4.0
Rscript process-scraped.R

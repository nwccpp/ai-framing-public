#!/bin/bash
#SBATCH --account=p32531
#SBATCH --partition=long
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1 # core
#SBATCH --mem=20G
#SBATCH --time=168:00:00
#SBATCH --mail-user=mandicai2028@u.northwestern.edu
#SBATCH --mail-type=ALL
#SBATCH --output=ai_framing_filtering.log

module load R/4.4.0
Rscript process-scraped.R

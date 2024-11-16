#!/bin/bash
#SBATCH -A p32531
#SBATCH -p long
#SBATCH -N 1
#SBATCH -t 168:00:00
#SBATCH --mem=5G
#SBATCH --ntasks-per-node=1
#SBATCH --mail-user=mandicai2028@u.northwestern.edu
#SBATCH --mail-type=ALL
#SBATCH --output=ai_framing_log_%A_%a.log
#SBATCH --array=1-27

# unload any modules that carried over from your command line session
module purge all
module load python/anaconda3.6
module load python-miniconda3
source activate my-virtenv-py38 

# Define an array of input files. Assuming these are now the appropriate CSV files with URLs.
# input_files=("sample_30_1.csv"
#              "sample_30_2.csv")

input_files=("ai_links_slimmed_2021-11.csv"
            "ai_links_slimmed_2021-12.csv"
            "ai_links_slimmed_2022-01.csv"
            "ai_links_slimmed_2022-02.csv"
            "ai_links_slimmed_2022-03.csv"
            "ai_links_slimmed_2022-04.csv"
            "ai_links_slimmed_2022-05.csv"
            "ai_links_slimmed_2022-06.csv"
            "ai_links_slimmed_2022-07.csv"
            "ai_links_slimmed_2022-08.csv"
            "ai_links_slimmed_2022-09.csv"
            "ai_links_slimmed_2022-10.csv"
            "ai_links_slimmed_2022-11.csv"
            "ai_links_slimmed_2022-12.csv"
            "ai_links_slimmed_2023-01_2.csv"
            "ai_links_slimmed_2023-01.csv"
            "ai_links_slimmed_2023-02.csv"
            "ai_links_slimmed_2023-03.csv"
            "ai_links_slimmed_2023-04.csv"
            "ai_links_slimmed_2023-05.csv"
            "ai_links_slimmed_2023-06.csv"
            "ai_links_slimmed_2023-07.csv"
            "ai_links_slimmed_2023-08.csv"
            "ai_links_slimmed_2023-09.csv"
            "ai_links_slimmed_2023-10.csv"
            "ai_links_slimmed_2023-11.csv"
            "ai_links_slimmed_2023-12.csv")

# Get the current input file based on the job array index
current_file="${input_files[$SLURM_ARRAY_TASK_ID - 1]}"

# Run the Python script on the current input file. Ensure this path is correct for your environment.
~/.conda/envs/my-virtenv-py38/bin/python /projects/p32531/ai-framing/scripts/scraper.py "$current_file"

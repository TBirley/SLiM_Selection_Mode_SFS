#!/bin/bash
#SBATCH --mail-type=ALL
#SBATCH --mail-user=YOUR_USERNAME
#SBATCH -p compute
#SBATCH --mem=1G
#SBATCH --time=7-00:00
#SBATCH -a 1-100%100
#SBATCH --job-name=YOUR_JOB_TITLE
#SBATCH -o YOUR_JOB_TITLE-%A_%a.out
#SBATCH -e YOUR_JOB_TITLE-%A_%a.err

#ABOVE THIS LINE ARE THE SLURM DIRECTIVES
#BELOW THIS LINE ARE THE COMMANDS TO RUN YOUR JOB

s=({1..100})

s_idx=0

echo ${SLURM_ARRAY_TASK_ID}

idx=0
			for i in ${s[@]}; do
                		((s_idx=s_idx+1))
                		((idx=idx+1))
										if [ $s_idx -eq ${#s[@]} ];
										then
										((s_idx=0))
										fi
                		if [ $idx -eq ${SLURM_ARRAY_TASK_ID} ];
                		then
                		echo stopping at $idx
                		break 1
                		fi

			done


s_val=${s[$s_idx]}

echo Indices
echo $s_idx
echo "Values used"
echo $s_val

module add slim/4.3.0
slim -s $s_val  -d K=500 -d Mu=1e-08 -d litterSize=10 -d g=1000 -d geneLength=1500 -d autoNo=20 -d wg_rho=1e-9 -d bg_rho=0.001 -d selCoeff=-0.001 SLiM_SCRIPT.slim

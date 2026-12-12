#!/bin/sh
set -eu
root=$(pwd)
out="$root/generated/expansions"
export CDR_INPUT="$root/generated/audit/cdr_sb_timing_inputs.csv"
export ANNOTATIONS_INPUT="$root/generated/extended/trial_annotations.csv"
export PET_INPUT="$out/results/pet_model_inputs.csv"
export DOSE_INPUT="$out/dose_response/results/correlation_sensitivity.csv"
for stage in . daily_function dose_response adversarial; do
  (cd "expansions/$stage" && Rscript run.R "$out/$stage/results")
done

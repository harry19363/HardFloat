#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

JOBS="${JOBS:-$(nproc)}"
BUILD_DIR="${BUILD_DIR:-test_run_dir/fp32_fpu_generated_rtl}"
LOG_DIR="$BUILD_DIR/logs"
HARNESS="hardfloat/tests/resources/csrc/FP32FPUGeneratedRTL.cpp"
EXE="$BUILD_DIR/VFP32FPU"
JOBS_FILE="$BUILD_DIR/jobs.tsv"

if [[ ! -x "$ROOT_DIR/berkeley-testfloat-3/build/Linux-x86_64-GCC/testfloat_gen" ]] &&
   ! command -v testfloat_gen >/dev/null 2>&1; then
  git submodule update --init berkeley-softfloat-3
  git submodule update --init berkeley-testfloat-3
  make -C berkeley-softfloat-3/build/Linux-x86_64-GCC -j "$JOBS" SPECIALIZE_TYPE=RISCV
  make -C berkeley-testfloat-3/build/Linux-x86_64-GCC -j "$JOBS" SPECIALIZE_TYPE=RISCV
fi

if command -v testfloat_gen >/dev/null 2>&1; then
  TESTFLOAT_GEN="$(command -v testfloat_gen)"
else
  TESTFLOAT_GEN="$ROOT_DIR/berkeley-testfloat-3/build/Linux-x86_64-GCC/testfloat_gen"
fi

sbt "runMain hardfloat.GenFP32FPU"

rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR" "$LOG_DIR"

verilator \
  -cc \
  --top-module FP32FPU \
  --Mdir "$BUILD_DIR" \
  -j "$JOBS" \
  generated/fp32_fpu/*.v \
  --exe "$HARNESS"

make -C "$BUILD_DIR" -j "$JOBS" -f VFP32FPU.mk VFP32FPU

rounding_names=(rnear_even rminMag rmin rmax rnear_maxMag rodd)
rounding_flags=(-rnear_even -rminMag -rmin -rmax -rnear_maxMag -rodd)
rounding_codes=(0 1 2 3 4 6)

: > "$JOBS_FILE"

add_fp_jobs() {
  local mode="$1"
  local testfloat_op="$2"
  for idx in "${!rounding_names[@]}"; do
    printf '%s|%s|%s|0|%s -tininessbefore %s\n' \
      "${mode}_${rounding_names[$idx]}_tininessbefore" \
      "$mode" "${rounding_codes[$idx]}" "${rounding_flags[$idx]}" "$testfloat_op" >> "$JOBS_FILE"
    printf '%s|%s|%s|1|%s -tininessafter %s\n' \
      "${mode}_${rounding_names[$idx]}_tininessafter" \
      "$mode" "${rounding_codes[$idx]}" "${rounding_flags[$idx]}" "$testfloat_op" >> "$JOBS_FILE"
  done
}

add_fp_jobs add f32_add
add_fp_jobs sub f32_sub
add_fp_jobs mul f32_mul
add_fp_jobs fma f32_mulAdd
add_fp_jobs i2f "-level2 i32_to_f32"

for idx in "${!rounding_names[@]}"; do
  printf '%s|%s|%s|1|%s -exact -level2 %s\n' \
    "f2i_${rounding_names[$idx]}" \
    "f2i" "${rounding_codes[$idx]}" "${rounding_flags[$idx]}" "f32_to_i32" >> "$JOBS_FILE"
done

printf 'lt|lt|0|1|f32_lt\n' >> "$JOBS_FILE"
printf 'eq|eq|0|1|f32_eq\n' >> "$JOBS_FILE"
printf 'gt|gt|0|1|f32_lt\n' >> "$JOBS_FILE"

export TESTFLOAT_GEN EXE LOG_DIR

run_job() {
  local spec="$1"
  local name mode rounding tininess soft_args
  IFS='|' read -r name mode rounding tininess soft_args <<< "$spec"
  local log="$LOG_DIR/$name.log"
  if "$TESTFLOAT_GEN" $soft_args | "$EXE" "$mode" "$rounding" "$tininess" > "$log"; then
    if grep -q "No errors found." "$log"; then
      printf 'PASS %s\n' "$name"
      return 0
    fi
  fi
  printf 'FAIL %s\n' "$name"
  tail -80 "$log" || true
  return 1
}

export -f run_job

echo "Running $(wc -l < "$JOBS_FILE") FP32FPU TestFloat jobs with JOBS=$JOBS"
xargs -P "$JOBS" -n 1 -d '\n' bash -c 'run_job "$1"' _ < "$JOBS_FILE"

echo "All FP32FPU generated RTL jobs passed."

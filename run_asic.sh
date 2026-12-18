#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p results/{synthesis,dft,formal,dft_formal,lint}
case "${1:-}" in
  synthesis) dc_shell -f syn_script.tcl | tee results/synthesis/syn.log ;;
  dft) dc_shell -f dft_script.tcl | tee results/dft/dft.log ;;
  formal) fm_shell -f fm_script.tcl | tee results/formal/fm.log ;;
  dft-formal) fm_shell -f dft_fm_script.tcl | tee results/dft_formal/dft_fm.log ;;
  lint) spyglass -project Lint.prj -batch -goal lint/lint_rtl | tee results/lint/spyglass.log
        find . -type f \( -iname moresimple.rpt -o -iname more_simple.rpt \) -not -path './results/*' -print -quit |
          while IFS= read -r report; do cp "$report" results/lint/More_simple.rpt; done
        test -s results/lint/More_simple.rpt ;;
  *) echo 'Usage: bash run_asic.sh {synthesis|dft|formal|dft-formal|lint}'; exit 2 ;;
esac

#!/bin/bash
set -eu

CWD=$PWD
CI_PROJECT_DIR=${CI_PROJECT_DIR:-$PWD}

BFH_EX_DIR=${BFH_EX_DIR:-examples}
BFH_TPL_DIR=${BFH_TPL_DIR:-templates}

LATEXMK_FLAGS="-lualatex -interaction=nonstopmode"


FAIL=false

if ! $FAIL; then
  cd $BFH_EX_DIR
  for FILE in $(find . -iname "*.tex"); do
    echo -e "\n[INFO] Building $FILE\n"
    if ! latexmk $LATEXMK_FLAGS $FILE > /dev/null; then 
      echo -e "\n\n[ERROR] $FILE FAILED!\n"
      FAIL=true
      break
    fi 
    echo -e "[INFO] $FILE OK"
  done
  
  cd $CWD
fi

if ! $FAIL; then
  cd $BFH_TPL_DIR
  for DIR in $(find . -maxdepth 1 -mindepth 1 -type d); do
    cd $DIR
    if [[ "$DIR" =~ "bfhlecture" ]]; then
      for MODE in slides handouts print tablet notes article; do
        echo -e "\n[INFO] Building $DIR $MODE\n"
        if ! make ${MODE} > /dev/null; then
          echo -e "\n\n[ERROR] $DIR $MODE FAILED!\n"
          FAIL=true
          break
        fi
      done
    else
      echo -e "\n[INFO] Building $DIR\n"
      if ! latexmk $LATEXMK_FLAGS > /dev/null; then 
        echo -e "\n\n[ERROR] $DIR FAILED!\n"
        FAIL=true
        break
      fi 
    fi
    cd -
    echo -e "[INFO] $DIR OK"
  done

  cd $CWD
fi

mkdir -p ${CI_PROJECT_DIR}/reports/pdfs > /dev/null 2>&1 || true
find {${BFH_EX_DIR},${BFH_TPL_DIR}} -iname "*.pdf" -exec cp {} ${CI_PROJECT_DIR}/reports/pdfs \;

if $FAIL; then
  mkdir ${CI_PROJECT_DIR}/reports/logs > /dev/null 2>&1 || true
  find {${BFH_EX_DIR},${BFH_TPL_DIR}} -iname "*.log" -exec cp {} ${CI_PROJECT_DIR}/reports/logs \;
  echo "[INFO] please inspect reports/logs for failure analysis"
  exit 1
fi

exit 0

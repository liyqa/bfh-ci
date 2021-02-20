# The BFH LaTeX CI
Document Classes, Packages and Templates Project

## Company
Bern University of Applied Sciences --  Department of Engineering and Information Technology 

## Author(s)
 * Andreas HABEGGER <andreas.habegger@bfh.ch>

## Purpose
This Git repository hosts the devolopment of LaTeX document classes, packages, and templates for use at the Bern University of Applied Sciences (BFH) in Switzerland.

## Create 
 * BFH-CI:
 ```bash
  CI_VERSION=0.0.2; git archive HEAD --prefix=tex/latex/bfh-ci/ tex/* --format=zip -o bfh-ci_v${CI_VERSION}zip
 ```
 * EXAMPLES:
 ```bash
  CI_VERSION=0.0.2; git archive HEAD --prefix=doc/latex/bfh-ci/examples/  --format=zip -o ../bfh-examples_v${CI_VERSION}.zip 
 ```

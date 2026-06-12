options obs=100;

/* Mock for adam.adtr: PK/efficacy target-lesion records over time, the
   columns spider.sas reads. */
data adtr_mock;
  length usubjid $20 paramcd $8 tr01pg1 $10 ittfl $1 anl01fl $1 ablfl $1;
  input usubjid $ dose01p paramcd $ tr01pg1 $ ittfl $ anl01fl $ ablfl $ ady avisitn pchg;
  datalines;
SUBJ-001 200 TRGTSUM Part_1 Y Y Y 1 0 0
SUBJ-001 200 TRGTSUM Part_1 Y Y N 21 1 -12
SUBJ-001 200 TRGTSUM Part_1 Y Y N 42 2 -28
SUBJ-001 200 TRGTSUM Part_1 Y Y N 63 3 -35
SUBJ-002 400 TRGTSUM Part_1 Y Y Y 1 0 0
SUBJ-002 400 TRGTSUM Part_1 Y Y N 21 1 -20
SUBJ-002 400 TRGTSUM Part_1 Y Y N 42 2 -45
SUBJ-002 400 TRGTSUM Part_1 Y Y N 63 3 -60
SUBJ-003 200 TRGTSUM Part_1 Y Y Y 1 0 0
SUBJ-003 200 TRGTSUM Part_1 Y Y N 28 1 8
SUBJ-003 200 TRGTSUM Part_1 Y Y N 56 2 22
SUBJ-004 400 TRGTSUM Part_1 Y Y Y 1 0 0
SUBJ-004 400 TRGTSUM Part_1 Y Y N 21 1 -15
SUBJ-004 400 TRGTSUM Part_1 Y Y N 49 2 -33
;
run;
data adtr_mock; set adtr_mock; tr01pg1='Part 1'; run;

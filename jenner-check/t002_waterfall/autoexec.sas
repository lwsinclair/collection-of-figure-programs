options obs=100;

/* Mock for adam.adtr: minimal columns the program reads, realistic shape. */
data adtr_mock;
  length usubjid $20 paramcd $8 tr01pg1 $10 ittfl $1 anl01fl $1;
  input usubjid $ dose01p paramcd $ tr01pg1 $ ittfl $ anl01fl $ pchg;
  datalines;
SUBJ-001 200 TRGTSUM Part_1 Y Y -65
SUBJ-002 200 TRGTSUM Part_1 Y Y -42
SUBJ-003 200 TRGTSUM Part_1 Y Y -12
SUBJ-004 400 TRGTSUM Part_1 Y Y -88
SUBJ-005 400 TRGTSUM Part_1 Y Y -55
SUBJ-006 400 TRGTSUM Part_1 Y Y -30
SUBJ-007 200 TRGTSUM Part_1 Y Y 8
SUBJ-008 400 TRGTSUM Part_1 Y Y 24
SUBJ-009 200 TRGTSUM Part_1 Y Y -5
SUBJ-010 400 TRGTSUM Part_1 Y Y -73
;
run;
data adtr_mock; set adtr_mock; tr01pg1='Part 1'; run;

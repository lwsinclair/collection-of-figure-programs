options obs=100;

/* Mock for adam.adpc: plasma PK concentrations by dose, visit, timepoint. */
data adpc_mock;
  length pkfl $1 avisit $20 atpt $12;
  input dose01p avisitn avisit $ atptn atpt $ aval pkfl $;
  datalines;
400 10101 CYC1D1 1 1H 120 Y
400 10101 CYC1D1 2 2H 210 Y
400 10101 CYC1D1 4 4H 180 Y
400 10101 CYC1D1 8 8H 95 Y
200 10101 CYC1D1 1 1H 70 Y
200 10101 CYC1D1 2 2H 130 Y
200 10101 CYC1D1 4 4H 110 Y
200 10101 CYC1D1 8 8H 60 Y
400 10128 CYC1D28 1 1H 140 Y
400 10128 CYC1D28 2 2H 230 Y
400 10128 CYC1D28 4 4H 200 Y
200 10128 CYC1D28 1 1H 80 Y
200 10128 CYC1D28 2 2H 150 Y
200 10128 CYC1D28 4 4H 120 Y
;
run;
data adpc_mock; set adpc_mock;
  if avisit='CYC1D1' then avisit='Cycle 1 day 1';
  else if avisit='CYC1D28' then avisit='Cycle 1 day 28';
run;

# SERIES NOT ADJUSTED
series{
   title=U37SMI
   name=U37SMI
   #file='u37smi.dat'
   #USE ABOVE FILE PATH FOR ANNUAL REVIEW
   file='/tsar-data/m3naics/x12/x12specs/u37smi.dat'
   #USE ABOVE FILE PATH FOR STEPS25
   format='datevalue'
   savelog=peaks}
transform{function=log   savelog=atr}
regression{
   variables=()
   #aictest=(td easter)
   savelog=ats}
arima{model=(3,1,0)(0,1,1)}
outlier{types=all span=(2009.sep,) critical=4.0 print=fts save=fts}
estimate{maxiter=500  print=default savelog=aicc}
check{print=all savelog=(lbq nrm)} forecast{maxlead=24}
x11{
   seasonalma=s3x9
   sigmalim=(1.5 3.0)
   appendfcst=yes
   #savelog=(m1 m7 m8 m9 m10 m11 q q2 fd8)
   savelog=all
   save=(d11 d16)
   print=default}
slidingspans{
   outlier=keep
   savelog=percent
   print=(percent yypercent)}
history {
  estimates=(sadj sadjchng fcst trend)
  target=final
  fixmdl=no
  fixreg=(outlier)
  save=(sar trr fcsterrors rot fch sfe)
  savelog=(aveabsrevsa aveabsrevchng)}
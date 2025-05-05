#  SERIES NOT ADJUSTED
series{
  title='U33JVS: Turbines and Generators'
  period=12   name=U33JVS
  format='datevalue'
  savelog=peaks}
transform{function=log   savelog=atr}
regression{
  variables=(td
                const
                ao1994.jan
                tc1999.jan
                ls2003.dec
                ls2002.dec)
  #aictest=(td easter)
  savelog=ats}
arima{model=(3,0,0)(1,1,0)}
outlier{types=all span=(2009.sep,) critical=4.0 print=fts save=fts}
#USE ABOVE OUTLIER SPEC FOR PRODUCTION  #outlier{types=(AO LS TC) print=fts save=fts}
#USE ABOVE OUTLIER SPEC FOR ANNUAL REVIEW
estimate{maxiter=500 savelog=aicc}
check{print=all savelog=(lbq nrm)} forecast{maxlead=24}
x11{
   seasonalma=(s3x3 s3x5 s3x9 s3x5 s3x5 s3x9 s3x3 s3x5 s3x9 s3x3 s3x9 s3x3)
   sigmalim=(1.5 3.0)
   appendfcst=yes
   #savelog=(m1 m7 m8 m9 m10 m11 q q2 fd8)
   savelog=all
   save=(d10 d11)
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
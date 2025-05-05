# SERIES NOT ADJUSTED
series{title=U12BVS
period=12
name=U12BVS
file='u12bvs.dat'
modelspan=(2002.jan,)
 format='datevalue'
 type=flow}
spectrum{savelog=peaks}
transform{
  function=log
  savelog=atr}
regression{
  variables=(td
                ls2002.feb
                ao2009.mar)
   savelog=ats}
arima{model=(0,1,1) (0,1,1)}
outlier{types=all span=(2010.dec,) critical=4.0 print=fts save=fts}
estimate{maxiter=500 savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
seasonalma=s3x5
sigmalim=(1.5 3.0)
appendfcst=yes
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
 save=(sar trr fcsterrors rot fch sfe)
 savelog=(aveabsrevsa aveabsrevchng)}

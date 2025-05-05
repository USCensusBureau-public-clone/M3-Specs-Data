# SERIES NOT ADJUSTED
series{
  title=U36KUO
  name=U36KUO
  file='u36kuo.dat'
  format='datevalue'
  modelspan=(2002.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
  savelog=atr}
regression{
  variables=(
                ao2004.jul
                ao2007.mar)
   savelog=ats}
arima{model=(0,1,2)(0,1,1)}
outlier{types=all span=(2009.sep,) critical=4.0 print=fts save=fts}
estimate{maxiter=500 savelog=aicc}
check{
  print=all
  savelog=(lbq nrm)}
  forecast{maxlead=24}
x11{
  seasonalma=s3x9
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
  fixreg=(outlier)
  save=(sar trr fcsterrors rot fch sfe)
  savelog=(aveabsrevsa aveabsrevchng)}
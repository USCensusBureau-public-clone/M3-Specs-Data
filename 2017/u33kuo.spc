# SERIES NOT ADJUSTED
series{
  title=U33KUO
  name=U33KUO
  file='u33kuo.dat'
  format='datevalue'
  savelog=peaks}
transform{
  function=log
  savelog=atr}
regression{
  variables=(ls1993.dec
                ao1995.sep
                ao1996.jun)
  #aictest=(td easter)
  savelog=ats}
arima{model=(2,1,0)(0,1,1)}
outlier{types=all span=(2009.sep,) critical=4.0 print=fts save=fts}
estimate{maxiter=500 savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x3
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
# Result - WARNING: Series should not be a candidate for seasonal adjustment #
        because the spectrum of the prior adjusted series (Table B1) #
        has no visually significant seasonal peaks.
# SERIES NOT ADJUSTED
series{
  title=U32CUO
  name=U32CUO
  format='datevalue'
  savelog=peaks}
transform{
  function=log
  savelog=atr}
regression{
  variables=(ao1992.jun
               tc1993.nov
               tc1994.sep
               ls1996.sep
               ls2001.jan
               ao2001.feb
               ao2002.jul
               ls2006.jun
               ls2007.mar)
arima{model=(3,1,0)(1,1,0)}
outlier{types=all span=(2009.sep,) critical=4.0 print=fts save=fts}
estimate{maxiter=500 savelog=aicc}
check{print=all savelog=(lbq nrm)} forecast{maxlead=24}
x11{seasonalma=s3x9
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
#Result - WARNING: Series should not be a candidate for seasonal adjustment #
        because the spectrum of the prior adjusted series (Table B1) #
        has no visually significant seasonal peaks.
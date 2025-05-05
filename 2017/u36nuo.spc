# SERIES NOT ADJUSTED
series{
   title=U36NUO
   name=U36NUO
   file='u36nuo.dat'
   format='datevalue'
   modelspan=(2002.jan,)
   type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
  savelog=atr}
regression{
   variables=(seasonal
                 ao2002.jul
                 ls2005.jun
                 ls2006.nov)
   savelog=ats}
arima{model=(3,1,0)}
outlier{types=all span=(2009.sep,) critical=4.0 print=fts save=fts}
estimate{maxiter=500 savelog=aicc}
check{print=all savelog=(lbq nrm)} forecast{maxlead=24}
x11{
   seasonalma=x11default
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
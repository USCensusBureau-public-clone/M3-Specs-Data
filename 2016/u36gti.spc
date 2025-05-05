# SERIES NOT ADJUSTED
series{
  title=U36GTI
  period=12
  name=U36GTI
  format='datevalue'
  savelog=peaks}
spectrum{savelog=peaks}
transform{   function=log
             savelog=atr}
regression{
   variables=( ao1997.jan
                 ao1998.aug
                 ls2000.mar
                 ao2000.dec
                 tc2002.aug   )
     savelog=ats}
arima{model=(3,1,0)(1,1,0)}
outlier{types=(AO LS TC) span=(2009.sep,) critical=4.0 print=fts}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)} forecast{maxlead=24}
x11{   seasonalma=s3x9
   sigmalim=(1.5 3 .0)
   appendfcst=yes
   savelog=all
   print=default}
slidingspans{   outlier=keep
   savelog=percent
   print=(percent yypercent)}
history {
   estimates=( sadj sadjchng fcst trend )
   target=final fixmdl=no
   fixreg=(outlier)
   savelog=all}

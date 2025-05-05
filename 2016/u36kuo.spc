# SERIES NOT ADJUSTED
series{
  title=U36KUO
  name=U36KUO
  file='u36kuo.dat'
  format='datevalue'
  savelog=peaks}
transform{
  function=log
  savelog=atr}
regression{
  variables=( ao1992.jan
                ls1993.dec
                ls1994.mar
                ls1997.oct
                ls2000.jan
                ls2001.jan
                tc2002.feb
                ao2004.jul
                ao2007.mar  )
   savelog=ats}
arima{model=(0,1,2)(0,1,1)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{
  print=all
  savelog=(lbq nrm)}
  forecast{maxlead=24}
x11{
  seasonalma=s3x9
  sigmalim=(1.5 3.0)
  appendfcst=yes
  savelog=all
}
slidingspans{
  outlier=keep
  savelog=percent
  print=(percent yypercent)}
history {
  estimates=( sadj sadjchng fcst trend )
  target=final
  fixmdl=no
  fixreg=(outlier)
  savelog=all
}

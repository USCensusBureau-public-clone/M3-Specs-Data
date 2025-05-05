# SERIES NOT ADJUSTED
series{
   title=U36NUO
   name=U36NUO
   file='u36nuo.dat'
   format='datevalue'
   savelog=peaks}
transform{
   function=log
   savelog=atr}
regression{
   variables=( seasonal
                 ls1994.sep
                 ao2002.jul
                 ls2005.jun
                 ls2006.nov   )
   savelog=ats}
arima{model=(3,1,0)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)} forecast{maxlead=24}
x11{
   seasonalma=x11default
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

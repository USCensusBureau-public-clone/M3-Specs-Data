# SERIES NOT ADJUSTED
series{
  title=U36LUO
  name=U36LUO
  file='u36luo.dat'
  format='datevalue'
  savelog=peaks}
transform{
  function=log
  savelog=atr}
regression{
  variables=( tc1993.mar
                ls1993.nov
                ao1994.apr
                ls1994.jun
                tc1994.jul
                ao1994.sep
                ls1995.jan
                ls1995.may
                ls1996.mar
                ls1997.jun
                ls1997.dec
                ls1998.mar
                ao1998.sep
                ls1999.mar
                ls2000.sep
                ls2001.oct
                ao2004.oct
                ls2006.aug
                ls2007.may
                tc1995.may  )
  savelog=ats}
arima{model=(0,1,3)(1,1,0)}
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

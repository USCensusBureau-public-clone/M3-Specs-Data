# SERIES NOT UDJUSTED
series{
   title=U27SMI
   name=U27SMI
   file='u27smi.dat'
   format='datevalue'
   savelog=peaks}
transform{function=log}
regression{
  variables=(ls1994.sep
                tc1995.aug
                ao1995.dec
                ls1998.feb
                ls2003.nov
                ls2005.dec)
}
arima{model=(3,1,0)(1,1,0)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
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
  estimates=(sadj sadjchng fcst trend)
  target=final
  fixmdl=no
  fixreg=(outlier)
  savelog=all
}
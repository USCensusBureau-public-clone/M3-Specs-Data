# SERIES NOT ADJUSTED
series{
   title=U37SMI
   name=U37SMI
   file='u37smi.dat'
   format='datevalue'
   savelog=peaks}
transform{
   function=log
}
regression{
   variables=(tc1992.aug
                 ao1992.sep)
}
arima{model=(3,1,0)(0,1,1)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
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
  estimates=(sadj sadjchng fcst trend)
  target=final
  fixmdl=no
  fixreg=(outlier)
  savelog=all
}
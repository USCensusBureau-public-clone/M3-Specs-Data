# SERIES NOT ADJUSTED
series{
   title=U37SWI
   name=U37SWI
   file='u37swi.dat'
   format='datevalue'
   savelog=peaks}
transform{
   function=log
}
regression{
   variables=(ls1993.mar
                  ao2004.aug)
}
arima{model=(0,1,3)(1,1,0)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)} forecast{maxlead=24}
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
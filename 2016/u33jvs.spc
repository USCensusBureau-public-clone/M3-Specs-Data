#  SERIES NOT ADJUSTED
series{
  title='U33JVS: Turbines and Generators'
  name=U33JVS
  file='u33jvs.dat'
  format='datevalue'
  savelog=peaks}
transform{
   function=log
}
regression{
  variables=(td
                const
                ao1994.jan
                tc1999.jan
                ls2003.dec
                ls2002.dec)
}
arima{model=(3,0,0)(1,1,0)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
   seasonalma=(s3x3 s3x5 s3x9 s3x5 s3x5 s3x9 s3x3 s3x5 s3x9 s3x3 s3x9 s3x3)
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

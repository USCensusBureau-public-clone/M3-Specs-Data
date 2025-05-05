series{
  title='U36EVS: Motor Veh. Parts'
  name=U36EVS
  file='u36evs.dat'
  format='datevalue'
  modelspan=(1997.jan,)
  type=flow
}
spectrum{savelog=peaks}
transform{
  function=log
}
regression{
  variables=(td
                tc1998.jun
                ao1998.jul
                ao2002.dec
                tc2007.jul
                ls2008.aug
                ls2008.dec
                so2009.jul
                ls2009.aug
                tc2010.feb)
}
arima{model=(0,1,3)(0 1 1)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x3 s3x5 s3x5 s3x5 s3x5)
  sigmalim=(1.5 3.0)
  appendfcst=yes
  savelog=all
}
slidingspans{
  outlier=keep
  savelog=percent
  print=(percent yypercent)
}
history {
estimates=(sadj sadjchng fcst trend)
target=final
fixmdl=no
  savelog=all
}

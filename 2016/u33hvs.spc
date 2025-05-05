series{
  title='U33HVS - Ventilation, Heating, AC, Refrigeration'
  name=U33HVS
  file='u33hvs.dat'
  format='datevalue'
  modelspan=(1998.jan,)
  type=flow
}
spectrum{savelog=peaks}
transform{
  function=log
}
regression{
  variables=(td
                ao1998.dec
                ao2003.dec
                ao2007.aug
                tc2008.feb
                AO2009.JAN)
}
arima{model=(2,1,0)(0,1,1)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x5 s3x3 s3x3 s3x3 s3x5 s3x3 s3x5 s3x5 s3x3 s3x3 s3x5 s3x3)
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

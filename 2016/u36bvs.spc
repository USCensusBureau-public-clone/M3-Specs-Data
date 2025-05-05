series{
  title='U36BVS: Lt. Trucks and Util. Vehs.'
  name=U36BVS
  file='u36bvs.dat'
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
                ao2004.jul
                tc2006.jul
                ls2008.mar
                ao2009.jun)
}
arima{model=(2,1,0)(0,1,1)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x5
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

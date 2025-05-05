series{
  title='U37BVS - Office and Institutional Furniture'
  name=U37BVS
  file='u37bvs.dat'
  format='datevalue'
  modelspan=(1999.jan,)
  type=flow
}
spectrum{savelog=peaks}
transform{
  function=log
}
regression{
  variables=(td
                tc2000.apr
                ao2004.mar
                ls2008.dec
                ls2009.jan)
}
arima{model=(0,1,4)(0,1,1)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x5 s3x5 s3x9 s3x9 s3x5 s3x5 s3x5 s3x5 s3x9 s3x9 s3x5 s3x9)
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

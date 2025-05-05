series{
  title='U24BVS - Asphalt Paving, Roofing and Saturated Mats Mfg'
  name=U24BVS
  file='u24bvs.dat'
  format='datevalue'
  modelspan=(2000.jan,)
  type=flow
}
spectrum{savelog=peaks}
transform{
  function=log
}
regression{
  variables=(td
               tc2000.jan
               tc2008.feb
               tc2008.dec
               ao2009.feb
               ao2009.dec
               ao2010.dec
               ao2013.jan
               tc2013.mar)
}
arima{model=(0,1,2)(0,1,1)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x5 s3x3 s3x5 s3x9 s3x5 s3x9 s3x9 s3x9 s3x9 s3x9 s3x9 s3x9)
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

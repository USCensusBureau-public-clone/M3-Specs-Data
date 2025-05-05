series{
  title='U27AVS - Nonmetallic Mineral Prod Mfg'
  name=U27AVS
  file='u27avs.dat'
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
                ls2003.nov
                ls2004.mar
                ls2008.nov)
}
arima{model=(0,1,1)(0,1,1)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x3 s3x3 s3x5 s3x5 s3x5 s3x3 s3x3 s3x5 s3x3 s3x5 s3x3 s3x3)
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

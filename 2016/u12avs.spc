series{
  title='U12AVS - Beverage Mfg'
  name=U12AVS
  file='u12avs.dat'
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
                ao2005.jul
                tc2009.jan
                tc2010.aug
                ls2011.nov)
}
arima{model=(0,1,4)(1,1,0)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x5 s3x5 s3x5 s3x5 s3x3 s3x3 s3x3 s3x5 s3x5 s3x5 s3x3 s3x5)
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

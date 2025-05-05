series{
  title='U26AVS - Tire Mfg'
  name=U26AVS
  file='u26avs.dat'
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
               ao1997.dec
               tc2000.apr
               ao2005.dec
               ls2008.aug
               ao2008.sep
               ls2009.jan
               LS2009.JUN
               LS2011.JUN
               ls2013.nov
               LS2014.FEB)
}
arima{model=(2,1,0)(1,1,0)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x5 s3x5 s3x9 s3x5 s3x5 s3x9 s3x9 s3x5 s3x9 s3x5 s3x9 s3x9)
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

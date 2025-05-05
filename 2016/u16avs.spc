series{
  title='U16AVS - Leather and Allied Prods Mfg'
  name=U16AVS
  file='u16avs.dat'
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
               ls2002.jan
               ao2004.dec
               ls2008.jan
               ls2008.apr)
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

series{
  title='U34AVS: Electronic Computers'
  name=U34AVS
  file='u34avs.dat'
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
                ao2006.oct
                ao2007.jul
                ls2010.dec
                TC2012.APR
                ls2015.mar)
}
arima{model=(3,1,0)(0,1,1)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x3 s3x5 s3x3 s3x3 s3x9 s3x3 s3x3 s3x5 s3x5 s3x3 s3x5 s3x5)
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

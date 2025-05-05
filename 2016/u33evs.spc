series{
  title='U33EVS - Industrial machinery Mfg'
  name=U33EVS
  file='u33evs.dat'
  modelspan=(1999.jan,)
  format='datevalue'
  type=flow
}
spectrum{savelog=peaks}
transform{
  function=log
}
regression{
  variables=(td
                ao2004.nov
                ao2006.apr
                ao2007.jan
                ao2007.apr
                tc2015.jan)
}
arima{model=(3,1,0)(0,1,1)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x5 s3x5 s3x3 s3x5 s3x5 s3x5 s3x3 s3x5 s3x5 s3x3 s3x5 s3x5)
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

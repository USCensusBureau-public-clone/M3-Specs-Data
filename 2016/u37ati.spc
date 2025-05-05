series{
  title='U37ATI - Household Furniture and Kitchen Cabs Mfg'
  period=12
  name=U37ATI
  file='u37ati.dat'
  format='datevalue'
  modelspan=(1997.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(  tc2001.mar
                 ls2002.sep
                 ao2008.apr
                 ao2009.jan
                 ls2010.apr
                 TC2013.FEB )
  savelog=ats
}
arima{model=(3,1,0)(0,1,1)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x5 s3x3 s3x3 s3x3 s3x3 s3x3 s3x5 s3x3 s3x3 s3x3 s3x3 s3x3)
  sigmalim=(1.5 3.0)
  appendfcst=yes
  savelog=all
  print=default
}
slidingspans{
  outlier=keep
  savelog=percent
  print=(percent yypercent)
}
history {
  estimates=( sadj sadjchng fcst trend )
  target=final
  fixmdl=no
  savelog=all
}

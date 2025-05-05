series{
  title='U33BTI - Lawn and Garden Tractors Equip Mfg'
  period=12
  name=U33BTI
  file='u33bti.dat'
  rmat='datevalue'
  modelspan=(1997.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(  ls1998.apr
                 ao2000.apr
                 ao2000.sep
                 ao2001.mar
                 tc2003.apr
                 ao2004.nov )
  savelog=ats
}
arima{model=(4,1,0)(0,1,1)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x3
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

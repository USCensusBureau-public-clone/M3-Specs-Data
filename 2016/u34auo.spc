# SERIES NOT ADJUSTED
series{
  title=U34AUO
  name=U34AUO
  file='u34auo.dat'
  format='datevalue'
  savelog=peaks}
transform{
  function=log
  savelog=atr}
regression{
  variables=(  seasonal
                 ao1995.nov
                 tc2005.mar
                 ls2005.may
                 ls2007.jul
                 ls2007.oct  )
}
arima{model=(3,1,0)}
outlier{types=(AO LS TC)  print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)} forecast{maxlead=24}
x11{
  seasonalma=s3x9
  sigmalim=(1.5 3.0)
  appendfcst=yes
  savelog=all
}
slidingspans{
  outlier=keep
  savelog=percent
  print=(percent yypercent)}
history {
  estimates=( sadj sadjchng fcst trend )
  target=final
  fixmdl=no
  fixreg=(outlier)
  savelog=all
}

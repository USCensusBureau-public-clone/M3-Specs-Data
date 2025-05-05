series{
  title='U36JTI - MISSILE, SPACE VEHICLE AND PARTS MFG, DEFENSE'
  period=12
  name=U36JTI
  file='u36jti.dat'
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
  variables=( seasonal
                ls1998.jan
                ao2000.jun
                tc2001.apr
                tc2005.dec
                ls2006.jan
                ao2007.mar
                ao2008.jan )
  savelog=ats
}
arima{model=(3,1,0)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=x11default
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

series{
  title='U22ATI - Pulp, Paper and Paperboard Mills'
  period=12
  name=U22ATI
  file='u22ati.dat'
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
  variables=( tc2003.mar
                ao2004.jul
                ls2008.dec
                ls2008.oct
                ao2009.may
                ao2010.mar
                ls2014.dec )
  user=(std1co31)
  usertype=tdstock
  file=stocktd1co31.rmx
  format="x12save"
  savelog=ats
}
arima{model=(3,1,0)(0,1,1)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x5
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

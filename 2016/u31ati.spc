series{
  title='U31ATI - Iron and Steel Mills, Ferrous, Ferroalloy and Steel Prods'
  period=12
  name=U31ATI
  file='u31ati.dat'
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
  variables=( ls2003.jun
                ao2004.jun
                ls2010.aug
                ls2016.jan  )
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

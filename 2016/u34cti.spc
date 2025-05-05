series{
  title='U34CTI - Other Computer Peripheral Equip Mfg'
  period=12
  name=U34CTI
  file='u34cti.dat'
  format='datevalue'
  modelspan=(1999.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
  savelog=atr
}
regression{
  variables=( seasonal
                ao2008.dec
                ao2013.dec
                ls2014.mar
                ls2014.dec  )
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

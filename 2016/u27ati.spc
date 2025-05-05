series{
  title='U27ATI - Nonmetallic Mineral Product Mfg'
  period=12
  name=U27ATI
  file='u27ati.dat'
  modelspan=(2002.jan,)
  format='datevalue'
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
  savelog=atr
}
regression{
  variables=( TDSTOCK[28]
                seasonal
                ls2003.nov
                ao2014.feb
                ls2015.mar )
  savelog=ats
}
arima{model=(4,1,0)}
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

series{
  title='U34BTI - Computer Storage Device Mfg'
  period=12
  name=U34BTI
  file='u34bti.dat'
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
  variables=( tdstock[28]
                ao2000.jan
                ao2000.dec
                ls2000.dec
                ls2001.sep
                ls2007.sep
                ls2007.jun
                tc2009.jan
                ls2009.dec
                ao2013.jun
                TC2013.MAY
                tc2015.sep )
  savelog=ats
}
arima{model=(3,1,0)(1,1,0)}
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

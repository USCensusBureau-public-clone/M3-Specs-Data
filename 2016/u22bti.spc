series{
  title='U22BTI - Paperboard Container Mfg'
  period=12
  name=U22BTI
  file='u22bti.dat'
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
                tc1997.mar
                ls1997.dec
                ao1998.dec
                ls1999.aug
                ls2002.sep
                ao2004.sep
                ls2008.dec
                tc2010.dec
                LS2010.JUL
                ls2014.may
                ls2014.dec
                ls2015.apr )
  savelog=ats
}
arima{model=(2,1,0)}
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

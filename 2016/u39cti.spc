series{
  title='U39CTI - Office Supplies - except paper - Mfg'
  period=12
  name=U39CTI
  file='u39cti.dat'
  format='datevalue'
  modelspan=(1998.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
  savelog=atr
}
regression{
  variables=( tdstock[28]
                ls2000.oct
                tc2001.mar
                ls2001.jun
                ls2003.jun
                ls2009.mar
                ao2014.jan )
  savelog=ats
}
arima{model=(0,1,1)(0,1,1)}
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

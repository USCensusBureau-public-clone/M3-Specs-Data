series{
  title='U33CTI - Construction Machinery Mfg'
  period=12
  name=U33CTI
  file='u33cti.dat'
  format='datevalue'
  modelspan=( 1997.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
  savelog=atr
}
regression{
  variables=( seasonal
                ls2004.jan
                ls2009.mar
                LS2014.OCT
                tc2015.jul
                ls2015.oct )
  savelog=ats
}
arima{model=(3,1,0)}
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

series{
  title='U33DTI - Mining, Oil, and Gas Field Machinery Mfg'
  period=12
  name=U33DTI
  file='u33dti.dat'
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
  variables=( ao2000.sep
                ao2001.may
                ao2001.aug
                ao2001.sep
                ls2004.jul
                ls2004.nov
                ls2014.jun
                ao2014.sep )
  savelog=ats
}
arima{model=(2,1,0)(0,1,1)}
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

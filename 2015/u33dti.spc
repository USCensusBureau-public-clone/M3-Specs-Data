series{
  title='U33DTI - Mining, Oil, and Gas Field Machinery Mfg'
  name=U33DTI
  file='u33dti.dat'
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
  variables=(ao2001.may
                ls2004.jul
                ao2001.sep
                ls2004.nov
                ao2000.sep
                ao2001.aug
                ls2014.jun
                ao2014.sep)
  savelog=ats
}
arima{model=(2,1,0)(0,1,1)}
outlier{types=(AO LS TC) span=(2014.dec,) critical=4.0 print=fts save=fts}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x5
  sigmalim=(1.5 3.0)
  appendfcst=yes
  savelog=all
  save=(d11 d16)
  print=default
}
slidingspans{
  outlier=keep
  savelog=percent
  print=(percent yypercent)
}
history {
  estimates=(sadj sadjchng fcst trend)
  target=final
  fixmdl=no
  save=(sar trr fcsterrors rot fch sfe)
  savelog=(aveabsrevsa aveabsrevchng)
}

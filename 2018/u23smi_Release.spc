series{
  title='U23SMI - Printing'
  name=U23SMI
  file='u23smi.dat'
  format='datevalue'
  modelspan=(2009.jan,)
  type=stock
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(seasonal
    ls2009.apr
    tc2012.apr
    ls2013.jul
    ls2013.nov
)
  savelog=ats
}
arima{model=(2,1,0)}
outlier{types=(AO LS TC) span=(2017.dec,) critical=4.0 print=fts save=fts}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x9 s3x9 s3x5 s3x5 s3x9 s3x5 s3x9 s3x9 s3x5 s3x5 s3x9 s3x9)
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
history{
  estimates=(sadj sadjchng fcst trend)
  target=final
  fixmdl=no
  save=(sar trr fcsterrors rot fch sfe)
  savelog=(aveabsrevsa aveabsrevchng)
}

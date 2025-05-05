series{
  title='U32AVS - Forging and Stamping'
  name=U32AVS
  file='u32avs.dat'
  format='datevalue'
  modelspan=(1997.jan,)
  type=flow
}
spectrum{savelog=peaks}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(td
                ls2002.sep
                tc2004.jan
                ao2004.nov
                ao2008.dec
                tc2010.oct)
  savelog=ats
}
arima{model=(3,1,0)(1,1,0)}
outlier{types=(AO LS TC) span=(2014.dec,) critical=4.5 print=fts save=fts}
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

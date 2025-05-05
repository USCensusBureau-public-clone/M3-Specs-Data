series{
  title='U23ATI - Printing and Related Support Svcs'
  name=U23ATI
  file='u23ati.dat'
  format='datevalue'
  modelspan=(2001.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(
                ao2002.jan
                tc2002.jun
                tc2008.nov
                ao2011.dec)
  savelog=ats
}
arima{model=(3,1,0)(0,1,1)}
outlier{types=(AO LS TC) span=(2014.dec,) critical=4.0 print=fts save=fts}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x3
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

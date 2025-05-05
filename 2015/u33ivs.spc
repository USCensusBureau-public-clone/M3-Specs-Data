series{
  title='U33IVS - Metalworking Machinery Mfg'
  name=U33IVS
  file='u33ivs.dat'
  format='datevalue'
  modelspan=(2001.jan,)
  type=flow
}
spectrum{savelog=peaks}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(td
                ao2002.nov
                tc2002.jan
                ao2003.aug
                ls2008.dec
                ao2009.dec
                tc2009.jun)
  savelog=ats
}
arima{model=(0,1,2)(0,1,1)}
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

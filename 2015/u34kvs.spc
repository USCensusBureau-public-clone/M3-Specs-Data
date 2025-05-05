series{
  title='U34KVS - Electromedical, measuring and Control Instrument Mfg'
  name=U34KVS
  file='u34kvs.dat'
  format='datevalue'
  modelspan=(2000.jan,)
  type=flow
}
spectrum{savelog=peaks}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(td
                tc2000.aug
                tc2002.dec
                ls2008.oct
                tc2009.apr
                ls2012.jan
                tc2012.apr
                ls2012.jun)
  savelog=ats
}
arima{model=(2,1,0)(0,1,1)}
outlier{types=(AO LS TC) span=(2014.dec,) critical=4.5 print=fts save=fts}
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

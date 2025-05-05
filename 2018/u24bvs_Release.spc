series{
  title='U24BVS - Asphalt Paving, Roofing and Saturated Mats Mfg'
  name=U24BVS
  file='u24bvs.dat'
  format='datevalue'
  modelspan=(2008.jan,)
  type=flow
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(td
   seasonal
   ao2009.feb
   ao2009.dec
   ao2013.jan
)
  savelog=ats
}
arima{model=(0,1,3)}
outlier{types=(AO LS TC) span=(2017.dec,) critical=4.5 print=fts save=fts}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x9 s3x3 s3x3 s3x5 s3x5 s3x5 s3x9 s3x5 s3x9 s3x9 s3x5 s3x3)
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

series{
  title='U27SFI - Nonmetallic Mineral Prods'
  name=U27SFI
  file='u27sfi.dat'
  format='datevalue'
  modelspan=(2010.jan,)
  type=stock
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(tdstock[28]
    seasonal
    ao2014.feb
    AO2013.Feb)
  savelog=ats
}
arima{model=(3,1,0)}
outlier{types=(AO LS TC) span=(2017.dec,) critical=4.0 print=fts save=fts}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x3 s3x9 s3x9 s3x5 s3x5 s3x5 s3x3 s3x3 s3x5 s3x3 s3x3 s3x3)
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

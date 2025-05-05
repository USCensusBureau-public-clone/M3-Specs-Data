series{
  title='U34DTI - Communications Equip Mfg - Nondefense'
  name=U34DTI
  file='u34dti.dat'
  format='datevalue'
  modelspan=(2006.jan,)
  type=stock
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(ao2006.apr
  tc2007.jun
  ao2008.aug
  tc2008.dec
    ls2009.jun
  tc2009.dec
    tc2010.mar
    tc2011.jan)
  savelog=ats
}
arima{model=(0,1,3)(0,1,1)}
outlier{types=(AO LS TC) span=(2017.dec,) critical=4.0 print=fts save=fts}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x3 s3x9 s3x3 s3x9 s3x5 s3x3
   s3x5 s3x3 s3x9 s3x9 s3x3 s3x9)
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

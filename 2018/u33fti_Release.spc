series{
  title='U33FTI - Vending, Laundry, and Other Machinery Mfg'
  name=U33FTI
  file='u33fti.dat'
  format='datevalue'
  modelspan=(2004.jan,)
  type=stock
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(ls2006.sep
  ls2006.dec
  ao2009.jan
  ls2011.jan
  ls2014.jun
  ao2014.sep
  ao2014.dec
  tc2017.mar)
  savelog=ats
}
arima{model=(4,1,0)(0,1,1)}
outlier{types=(AO LS TC) span=(2017.dec,) critical=4.0 print=fts save=fts}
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
history{
  estimates=(sadj sadjchng fcst trend)
  target=final
  fixmdl=no
  save=(sar trr fcsterrors rot fch sfe)
  savelog=(aveabsrevsa aveabsrevchng)
}

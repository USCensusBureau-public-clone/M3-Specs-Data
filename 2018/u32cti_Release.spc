series{
  title='U32CTI - Boiler, Tank and Shipping Container Mfg'
  name=U32CTI
  file='u32cti.dat'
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
  variables=(tdstock[28]
  ao2006.may
  ao2008.dec
  ls2009.oct
  ao2010.jul
    ls2010.dec
    ao2011.mar
  ao2013.aug)
  savelog=ats
}
arima{model=(4,1,0)(1,1,0)}
outlier{types=(AO LS TC) span=(2017.dec,) critical=4.0 print=fts save=fts}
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
history{
  estimates=(sadj sadjchng fcst trend)
  target=final
  fixmdl=no
  save=(sar trr fcsterrors rot fch sfe)
  savelog=(aveabsrevsa aveabsrevchng)
}

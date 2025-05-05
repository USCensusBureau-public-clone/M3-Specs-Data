series{
  title='U34BTI - Computer Storage Device Mfg'
  name=U34BTI
  file='u34bti.dat'
  format='datevalue'
  modelspan=(2003.jan,)
  type=stock
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(tdstock[28]
    ls2007.jun
    ls2007.sep
    tc2009.jan
    ls2009.dec
  tc2013.may
    ao2013.jun
    tc2015.sep
    ls2016.dec)
  savelog=ats
}
arima{model=(3,1,0) (1,1,0)}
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

series{
  title='U33GTI - Photographic Equipment Mfg'
  name=U33GTI
  file='u33gti.dat'
  format='datevalue'
  modelspan=(2002.jan,)
  type=stock
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(tc2005.sep
    ao2006.jun
    ao2007.dec
    ls2008.jan
    tc2009.mar
    ao2009.aug
    ls2011.dec
    ao2012.apr)
  savelog=ats
}
arima{model=(0,1,2)(0,1,1)}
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

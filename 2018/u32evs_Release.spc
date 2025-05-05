series{
  title='U32EVS - Small Arms and Ordnance Mfg, Nondefense'
  name=U32EVS
  file='u32evs.dat'
  format='datevalue'
  modelspan=(2006.jan,)
  type=flow
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(td
    ao2008.nov
  ls2011.feb
    ls2013.dec
  savelog=ats
}
arima{model=(3,1,0) (0,1,1)}
outlier{types=(AO LS TC) span=(2017.dec,) critical=4.5 print=fts save=fts}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x9 s3x5 s3x9 s3x9 s3x5 s3x9 s3x5 s3x9 s3x3 s3x9 s3x5 s3x5)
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

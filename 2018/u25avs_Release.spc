series{
  title='U25AVS - Pesticide, Fertilizer, and Other Agri Chem Mfg'
  name=U25AVS
  file='u25avs.dat'
  modelspan=(2005.jan,)
  format='datevalue'
  type=flow
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(td
   tc2008.jun
   ao2009.oct
   tc2010.may
   tc2012.may)
  savelog=ats
}
arima{model=(0,1,4) (1,1,0)}
outlier{types=(AO LS TC) span=(2017.dec,) critical=4.5 print=fts save=fts}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x9 s3x3 s3x5 s3x5 s3x3 s3x5 s3x3 s3x3 s3x3 s3x5 s3x5 s3x5)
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

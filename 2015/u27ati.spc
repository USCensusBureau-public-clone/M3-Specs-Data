series{
  title='U27ATI - Nonmetallic Mineral Product Mfg'
  name=U27ATI
  file='u27ati.dat'
  modelspan=(2002.jan,)
  format='datevalue'
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(TDSTOCK[28]
                seasonal
                ao2014.feb  ao2014.jun
                ls2003.nov  ls2014.jul)
  savelog=ats
}
arima{model=(3,1,0)}
outlier{types=(AO LS TC) span=(2014.dec,) critical=4.0 print=fts save=fts}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=x11default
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

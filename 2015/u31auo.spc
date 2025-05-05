series{
  title='U31AUO - Iron and Steel Mills Ferrous Ferroalloy Steel Product Mfg'
  name=U31AUO
  file='u31auo.dat'
  format='datevalue'
  modelspan=(1997.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(seasonal
                ao2003.feb
                ls2003.oct
                ao2004.jun
                ls2007.jun
                tc2008.jul
                ls2009.jun
                ao2010.jun
                ao2010.oct
                ls2011.feb
                ao2011.may
                AO2013.JAN)
  savelog=ats
}
arima{model=(0,1,3)}
outlier{types=(AO LS TC) span=(2014.dec,) critical=4.5 print=fts save=fts}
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
history {
  estimates=(sadj sadjchng fcst trend)
  target=final
  fixmdl=no
  save=(sar trr fcsterrors rot fch sfe)
  savelog=(aveabsrevsa aveabsrevchng)
}

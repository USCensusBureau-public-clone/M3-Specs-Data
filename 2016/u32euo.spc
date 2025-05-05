series{
  title='U32EUO - Small Arms and Ordnance Mfg, NonDef'
  name=U32EUO
  file='u32euo.dat'
  format='datevalue'
  modelspan=(1998.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(seasonal
                ao1998.jul
                tc1999.oct
                ao1999.nov
                ao2002.jul
                ls2002.oct
                ls2004.feb
                tc2004.dec
                ls2012.dec)
  savelog=ats
}
arima{model=(2,1,0)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x5
  sigmalim=(1.5 3.0)
  appendfcst=yes
  savelog=all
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
  savelog=all
}

#SERIES NOT SEASONALLY ADJUSTED
series{
  title='U34ETI - Communications Equip Mfg - Defense'
  name=U34ETI
  format='datevalue'
  modelspan=(2002.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{function=log savelog=atr}
regression{
  variables=(
                tc2004.dec
                ao2005.apr
                ao2005.dec
                tc2006.jun
                ao2006.dec)
  savelog=ats
}
arima{model=(3,1,0) (1,1,0)}
outlier{types=(AO LS TC) span=(2010.dec,) print=fts save=fts critical=4.0 print=fts save=fts}
estimate{maxiter=500 savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x9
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

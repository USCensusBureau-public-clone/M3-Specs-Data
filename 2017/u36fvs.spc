series{
  title='U36FVS: Nondef. Aircraft'
  name=U36FVS
  file='u36fvs.dat'
  format='datevalue'
  modelspan=(2002.jan,)
  type=flow
}
spectrum{savelog=peaks}
transform{function=log savelog=atr}
regression{
  variables=(td
                tc2005.apr
                ls2005.oct
                ao2005.dec
                tc2008.oct)
  savelog=ats
}
arima{model=(2,1,0) (0,1,1)}
outlier{types=(AO LS TC) span=(2010.dec,) critical=4.5 print=fts save=fts}
estimate{maxiter=500 savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x9
  sigmalim=(1.5 3.0)
  appendfcst=yes #savelog=(m1 m7 m8 m9 m10 m11 q q2 fd8)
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

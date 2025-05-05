series{
  title='U11SMI - Food products'
  name=U11SMI
  file='u11smi.dat'
  format='datevalue'
  modelspan=(2005.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(seasonal
                tdstock[28]
                ao2007.jun
                ao2007.sep
                ls2008.mar
                tc2008.jun
                ao2010.dec
                tc2016.aug)
  savelog=ats
}
arima{model=(0,1,2)}
outlier{types=(AO LS TC) span=(2010.dec,) critical=4.0 print=fts save=fts}
estimate{maxiter=500 savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x5
  sigmalim=(1.5 3.0)
  appendfcst=yes
  #savelog=(m1 m7 m8 m9 m10 m11 q q2 fd8)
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

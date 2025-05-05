series{
  title='U21SWI - Wood Products'
  name=U21SWI
  file='u21swi.dat'
  format='datevalue'
  modelspan=(2002.jan,)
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
                ao2006.may
                ls2008.dec
                ao2013.jan)
  savelog=ats
}
arima{model=(0,1,3)}
outlier{types=(AO LS TC) span=(2010.dec,) critical=4.0 print=fts save=fts}
estimate{maxiter=500 savelog=aicc}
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

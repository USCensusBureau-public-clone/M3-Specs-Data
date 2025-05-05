series{
  title='U33CUO - Construction Machinery Mfg'
  name=U33CUO
  file='u33cuo.dat'
  format='datevalue'
  modelspan=(2001.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(
                tdstock[28]
                ls2004.feb
                ao2008.feb
                ao2012.dec)
  savelog=ats
}
arima{model=(0,1,4)(0,1,1)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x3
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

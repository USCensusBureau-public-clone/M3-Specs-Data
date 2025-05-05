series{
  title='U33IVS - Metalworking Machinery Mfg'
  name=U33IVS
  file='u33ivs.dat'
  format='datevalue'
  modelspan=(2001.jan,)
  type=flow
}
spectrum{savelog=peaks}
transform{
  function=log
}
regression{
  variables=(td
                tc2002.jan
                ao2002.nov
                ao2003.aug
                ls2008.dec
                tc2009.jun
                ao2009.dec)
}
arima{model=(0,1,2)(0,1,1)}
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

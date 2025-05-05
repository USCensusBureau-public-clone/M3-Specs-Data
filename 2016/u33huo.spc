series{
  title='U33HUO - Ventilation, Heating, AC and Refrigeration'
  name=U33HUO
  file='u33huo.dat'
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
  variables=(tdstock[28]
                ls2004.dec
                ls2005.nov
                tc2007.feb
                ao2008.jan
                tc2008.mar
                ls2012.aug
                ao2014.mar)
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

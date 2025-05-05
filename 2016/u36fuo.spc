series{
  title='U36FUO - AIRCRAFT MFG - NONDEFENSE'
  name=U36FUO
  file='u36fuo.dat'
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
               tc1997.nov
               tc1998.dec
               tc2002.aug
               ls2004.jul
               ls2005.may
               tc2005.may
               ls2005.nov
               ao2005.dec
               ao2006.aug
               ls2014.jul)
  savelog=ats
}
arima{model=(3,1,0)}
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

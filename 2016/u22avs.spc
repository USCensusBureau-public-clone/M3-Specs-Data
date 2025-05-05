series{
  title='U22AVS - Pulp, Paper, and paperboard Mills'
  name=U22AVS
  file='u22avs.dat'
  format='datevalue'
  modelspan=(1997.jan,)
  type=flow
}
spectrum{savelog=peaks}
transform{
  function=log
}
regression{
  variables=(td
               tc1999.mar
               ao1999.oct
               ao2000.aug
               ls2001.jul
               ls2001.dec
               ao2002.jun
               ao2006.dec
               tc2008.aug
               ls2008.dec
               tc2014.dec)
}
arima{model=(3,1,0)(1,1,0)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=x11default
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

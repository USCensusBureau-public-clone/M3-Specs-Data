series{
  title='U34GVS: Semiconductors'
  name=U34GVS
  file='u34gvs.dat'
  format='datevalue'
  modelspan=(1999.jan,)
  type=flow
}
spectrum{savelog=peaks}
transform{
  function=log
}
regression{
  variables=(td
                ao2000.dec
                ao2003.jul
                ao2008.jun
                ls2008.dec
                tc2009.jan
                ao2009.jun
                ls2009.dec
                tc2010.feb
                tc2010.may
                ao2010.jun
                ao2010.mar
                TC2012.MAR
                tc2012.may)
}
arima{model=(3,1,0)(1,1,0)}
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

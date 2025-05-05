series{
  title='U34HVS: Semiconductors'
  name=U34HVS
  file='u34hvs.dat'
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
                ao1998.dec
                ls1999.jun
                ls2001.mar
                ls2001.apr
                ao2001.jun
                ls2002.sep
                ao2004.mar
                ls2004.nov
                ls2008.oct
                tc2014.nov
                ao2015.mar)
}
arima{model=(3,1,0)(0,1,1)}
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

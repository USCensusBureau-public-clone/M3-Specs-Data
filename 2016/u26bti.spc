series{
  title='U26BTI - Other Plastics and Rubber Product Mfg'
  period=12
  name=U26BTI
  file='u26bti.dat'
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
  variables=( ao2000.mar
                ls2002.feb
                tc2002.jun
                ls2002.sep
                ls2005.jan
                tc2005.sep
                ls2006.dec
                ao2008.aug
                ls2008.dec
                tc2008.dec
                tc2009.dec
                ao2011.mar
                ls2011.jun )
  savelog=ats
}
arima{model=(3,1,0)(0,1,1)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=x11default
  sigmalim=(1.5 3.0)
  appendfcst=yes
  savelog=all
  print=default
}
slidingspans{
  outlier=keep
  savelog=percent
  print=(percent yypercent)
}
history {
  estimates=( sadj sadjchng fcst trend )
  target=final
  fixmdl=no
  savelog=all
}

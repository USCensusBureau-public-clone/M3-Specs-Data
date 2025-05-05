series{
  title='U11SWI - Food products'
  name=U11SWI
  file='u11swi.dat'
  format='datevalue'
  modelspan=(1997.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
}
regression{
  variables=(tdstock[28]
                ao2005.jan
                ls2005.jun
                tc2006.oct
                ao2009.mar
                ls2013.oct)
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

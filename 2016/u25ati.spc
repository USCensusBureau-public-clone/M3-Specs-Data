series{
  title='U25ATI - Pesticide, Fertilizer and Other Agri Chem Mfg'
  period=12
  name=U25ATI
  file='u25ati.dat'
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
  variables=( ao2001.jan
                tc2002.oct
                tc2008.jun
                ao2008.nov
                ls2009.jun
                ao2011.apr
                ao2011.nov
                ao2014.oct )
  savelog=ats
}
arima{model=(2,1,0)(1,1,0)}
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

series{
  title='U36GUO - Aircraft Mfg, Def'
  name=U36GUO
  file='u36guo.dat'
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
  variables=(seasonal
                ao1998.dec
                ls2000.jun
                ls2001.oct
                ls2002.mar
                ls2005.oct
                ao2007.dec
                ls2008.jan
                ao2012.dec
                tc2015.nov)
  savelog=ats
}
arima{model=(2,1,0)}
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

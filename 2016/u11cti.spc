series{
  title='U11CTI - Meat, Poultry and Seafood Processing'
  period=12
  name=U11CTI
  file='u11cti.dat'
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
  variables=( tdstock[28]
                tc1998.jan
                ao2000.mar
                ls2003.dec
                ao2004.dec
                ao2005.oct
                ls2009.jun
                ao2009.sep
                ao2011.jan
                ls2015.nov )
  savelog=ats
}
arima{model=(0,1,3)(0,1,1)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x3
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

series{
  title='U32ETI - Small Arms and Ordnance Mfg, Defense'
  period=12
  name=U32ETI
  file='u32eti.dat'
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
  variables=( ao1997.nov
               ls1998.nov
               ao1999.dec
               ls2000.dec
               ao2003.dec
               tc2009.mar
               tc2011.jan
               AO2011.DEC
               ao2012.nov
               tc2013.may )
  savelog=ats
}
arima{model=(0,1,3)(1,1,0)}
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

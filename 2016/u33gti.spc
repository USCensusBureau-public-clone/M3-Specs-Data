series{
  title='U33GTI - Photographic Equipment Mfg'
  period=12
  name=U33GTI
  file='u33gti.dat'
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
                tc2000.dec
                tc2005.sep
                ao2006.jun
                ao2007.dec
                ls2008.jan
                tc2009.mar
                ao2009.aug
                ls2011.dec
                AO2012.APR )
  savelog=ats
}
arima{model=(0,1,2)(0,1,1)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x5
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

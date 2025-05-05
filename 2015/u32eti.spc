series{
  title='U32ETI - Small Arms and Ordnance Mfg, Defense'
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
  variables=(ls1998.nov
               ao1999.dec
               ls2000.dec
               tc2011.jan
               ao1997.nov
               tc2009.mar
               ao2003.dec
               ao2012.nov
               AO2011.DEC)
  savelog=ats
}
arima{model=(0,1,3)(1,1,0)}
outlier{types=(AO LS TC) span=(2014.dec,) critical=4.0 print=fts save=fts}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x3
  sigmalim=(1.5 3.0)
  appendfcst=yes
  savelog=all
  save=(d11 d16)
  print=default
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
  save=(sar trr fcsterrors rot fch sfe)
  savelog=(aveabsrevsa aveabsrevchng)
}

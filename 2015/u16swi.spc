series{
  title='U16SWI - Leather and Allied Prods'
  name=U16SWI
  file='u16swi.dat'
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
  variables=(seasonal
               tdstock[28]
               tc2002.feb
               ls2002.aug
               tc2002.nov
               ao2005.jul
               tc2005.oct
               tc2006.jan
               ls2007.jul
               ls2009.jan
               ls2012.aug
               ao2002.jan
               ls2008.apr
               AO2012.DEC)
  savelog=ats
}
arima{model=(0,1,2)}
outlier{types=(AO LS TC) span=(2014.dec,) critical=4.0 print=fts save=fts}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x5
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

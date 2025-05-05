series{
  title='U39SWI - Miscellaneous Prods'
  name=U39SWI
  file='u39swi.dat'
  format='datevalue'
  modelspan=(1997.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
}
regression{
  variables=(seasonal
                tdstock[28]
                tc2003.mar
                ls2003.jul
                ls2003.sep
                tc2004.apr
                ls2004.oct
                ao2005.feb
                tc2005.apr
                ls2006.jul
                ls2013.jul
                tc2013.sep)
}
arima{model=(0,1,4)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x9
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

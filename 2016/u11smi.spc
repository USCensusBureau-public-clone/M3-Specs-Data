series{
  title='U11SMI - Food products'
  name=U11SMI
  file='u11smi.dat'
  format='datevalue'
  modelspan=(2000.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
}
regression{
  variables=(seasonal
                tdstock[28]
                ao2001.jan
                ao2003.nov
                ls2007.may
                ao2007.jun
                ao2007.sep
                ls2008.mar
                tc2008.jun
                ao2010.dec)
}
arima{model=(0,1,2)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x5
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

series{
  title='U34SFI - Computers and Electronic Prods'
  name=U34SFI
  file='u34sfi.dat'
  format='datevalue'
  modelspan=(1998.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
}
regression{
  variables=(tc2001.mar
                ls2001.sep
                ls2002.sep
                ao2006.feb
                ao2006.oct
                AO2008.Dec)
}
arima{model=(0,1,3)(0,1,1)}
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

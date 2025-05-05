series{
  title='U39SFI - Miscellaneous Prods'
  name=U39SFI
  file='u39sfi.dat'
  format='datevalue'
  modelspan=(2001.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
}
regression{
  variables=(tc2003.jul
                ls2003.sep
                ao2003.nov
                ao2007.apr
                ao2015.may)
}
arima{model=(0,1,2)(0,1,1)}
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

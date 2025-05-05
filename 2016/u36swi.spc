series{
  title='U36SWI - Transportation Equip'
  name=U36SWI
  file='u36swi.dat'
  format='datevalue'
  modelspan=(1998.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
}
regression{
  variables=(ls2002.mar
                ls2002.dec
                ao2005.aug
                ao2006.aug)
}
arima{model=(4,1,0)(0,1,1)}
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

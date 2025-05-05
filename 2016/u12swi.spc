series{
  title='U12SWI - Bevarage and Tobacco Prods'
  name=U12SWI
  file='u12swi.dat'
  format='datevalue'
  modelspan=(1997.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
}
regression{
  variables=(ls1997.aug
                ls2004.aug
                ls2005.oct
                ao2010.sep
                ls2012.oct)
}
arima{model=(0,1,2)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x9 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x9)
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

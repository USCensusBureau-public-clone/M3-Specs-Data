series{
  title='U16SFI - Leather and Allied Prods'
  name=U16SFI
  file='u16sfi.dat'
  format='datevalue'
  modelspan=(2002.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
}
regression{
  variables=(ls2001.apr
                ls2002.feb
                ao2002.aug
                tc2008.apr)
}
arima{model=(0,1,3)(0,1,1)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x5 s3x5 s3x5 s3x3 s3x3 s3x5 s3x5 s3x5 s3x5 s3x3 s3x3 s3x5)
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

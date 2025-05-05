series{
  title='U31DVS - Nonferrous Metal Foundries'
  name=U31DVS
  file='u31dvs.dat'
  format='datevalue'
  modelspan=(2000.jan,)
  type=flow
}
spectrum{savelog=peaks}
transform{
  function=log
}
regression{
  variables=(td)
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

series{
  title='U13SWI - Textile Mills'
  name=U13SWI
  file='u13swi.dat'
  format='datevalue'
  modelspan=(1999.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
}
regression{
  variables=(seasonal
               tdstock[28]
               ao2008.feb
               ao2008.dec
               ls2009.jan
               ao2014.jan)
}
arima{model=(0,1,1)}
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

series{
  title='U36KVS - Railroad Rolling Stock'
  name=U36KVS
  file='u36kvs.dat'
  format='datevalue'
  modelspan=(2000.jan,)
  type=flow
}
spectrum{savelog=peaks}
transform{function=log savelog=atr}
regression{
  variables=(td
                ao2000.jun
                ao2006.jun
                ao2007.sep
                ao2008.jan
                ls2008.oct
                ls2015.feb)
  savelog=ats
}
arima{model=(2,1,0) (1,1,0)}
outlier{types=(AO LS TC) span=(2010.dec,) critical=4.5 print=fts save=fts}
estimate{maxiter=500 savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x3 s3x5 s3x5 s3x5 s3x9 s3x5 s3x5 s3x9 s3x5 s3x9 s3x9 s3x5)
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

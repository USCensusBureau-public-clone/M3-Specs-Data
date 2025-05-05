series{
  title='U33LVS - Pump and Compressor Mfg'
  name=U33LVS
  file='u33lvs.dat'
  format='datevalue'
  modelspan=(1997.jan,)
  type=flow
}
spectrum{savelog=peaks}
transform{
  function=log
}
regression{
  variables=(td
               tc1998.feb
               ls2001.jun
               ao2003.jan
               tc2004.apr
               ls2008.dec
               LS2011.OCT
               LS2014.FEB)
}
arima{model=(0,1,3)(1,1,0)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x5 s3x3 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x3 s3x5 s3x5 s3x3)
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

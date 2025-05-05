series{
  title='U32EVS - Small Arms and Ordnance Mfg, Nondefense'
  name=U32EVS
  file='u32evs.dat'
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
                ls2001.jan
                tc2008.nov
                ls2013.feb
                ls2013.dec
                ao2014.sep)
}
arima{model=(0,1,3)(0,1,1)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x3 s3x5 s3x3 s3x5)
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

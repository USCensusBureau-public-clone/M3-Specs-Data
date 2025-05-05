series{
  title='U34FVS - Audio and Video Equip Mfg'
  name=U34FVS
  file='u34fvs.dat'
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
                ao2001.dec
                tc2006.mar
                tc2008.apr
                ls2008.nov
                ao2009.may
                ao2010.aug
                AO2013.JUN
                ao2015.mar
                ls2015.jun)
}
arima{model=(2,1,0)(1,1,0)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x9 s3x9 s3x9 s3x9 s3x9 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5)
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

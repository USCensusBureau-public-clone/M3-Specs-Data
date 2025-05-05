series{
  title='U34CVS - Other Computer Peripheral Equip Mfg'
  name=U34CVS
  file='u34cvs.dat'
  format='datevalue'
  modelspan=(2000.jan,)
  type=flow
}
spectrum{savelog=peaks}
transform{
  function=log
}
regression{
  variables=(td
                ls2001.apr
                ls2007.jan
                ao2010.feb
                ls2012.mar
                ao2014.mar
                tc2015.jan)
}
arima{model=(3,1,0)(1,1,0)}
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

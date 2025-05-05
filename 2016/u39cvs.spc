series{
  title='U39CVS - Office Supplies (Except Paper)'
  name=U39CVS
  file='u39cvs.dat'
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
                tc1998.jun
                ls1999.may
                ls2001.jan
                ao2001.jun
                ls2003.jul
                AO2011.sep
                LS2011.DEC)
}
arima{model=(0,1,1)(0,1,1)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x3 s3x5 s3x5 s3x5 s3x5 s3x3 s3x3 s3x5 s3x5 s3x3 s3x3 s3x3)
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

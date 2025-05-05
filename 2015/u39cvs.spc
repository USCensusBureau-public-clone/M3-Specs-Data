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
  savelog=atr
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
  savelog=ats
}
arima{model=(0,1,1)(0,1,1)}
outlier{types=(AO LS TC) span=(2014.dec,) critical=4.5 print=fts save=fts}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x3 s3x5 s3x5 s3x5 s3x5 s3x3 s3x3 s3x5 s3x5 s3x3 s3x3 s3x3)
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

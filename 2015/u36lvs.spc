series{
  title='U36LVS - Ship and Boat Building Non-defense'
  name=U36LVS
  file='u36lvs.dat'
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
                tc1998.oct
                tc1998.dec
                tc1998.jan
                tc2003.dec
                tc2005.jan
                ls2006.aug
                ls2010.dec
                ls2008.nov
                TC2014.JAN)
  savelog=ats
}
arima{model=(2,1,0)(1,1,0)}
outlier{types=(AO LS TC) span=(2014.dec,) critical=4.5 print=fts save=fts}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x9 s3x9 s3x5 s3x5 s3x9 s3x5 s3x9 s3x9 s3x9 s3x5 s3x9 s3x9)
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

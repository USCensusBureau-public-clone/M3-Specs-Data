series{
  title='U33EVS - Industrial machinery Mfg'
  name=U33EVS
  modelspan=(2002.jan,)
  format='datevalue'
  type=flow
}
spectrum{savelog=peaks}
transform{function=log savelog=atr}
regression{
  variables=(td
                ao2004.nov
                ao2006.apr
                ao2007.jan
                ao2007.apr
                tc2014.oct
                tc2015.jan)
  savelog=ats
}
arima{model=(3,1,0)(0,1,1)}
outlier{types=(AO LS TC) span=(2010.dec,) critical=4.5 print=fts save=fts}
estimate{maxiter=500 savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x5 s3x5 s3x3 s3x5 s3x5 s3x5 s3x3 s3x5 s3x5 s3x3 s3x5 s3x5)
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

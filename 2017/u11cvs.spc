series{
  title='U11CVS - Meat, Poultry and Seafood Prod Mfg'
  name=U11CVS
  file='u11cvs.dat'
  format='datevalue'
  modelspan=(2004.jan,)
  type=flow
}
spectrum{savelog=peaks}
transform{function=log savelog=atr}
regression{
  variables=(td
               ao2004.mar
               ls2004.aug
  ao2005.oct
  ao2011.jan
)
  savelog=ats
}
arima{model=(1 1 0)(0 1 1)}
outlier{types=(AO LS TC) span=(2010.dec,) critical=4.5 print=fts save=fts}
estimate{maxiter=500 savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x5)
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

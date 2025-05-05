series{
  title='U12SWI - Bevarage and Tobacco Prods'
  name=U12SWI
  file='u12swi.dat'
  format='datevalue'
  modelspan=(2003.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(seasonal
                #tdstock[28]
                tc2004.aug
                tc2004.sep
                ls2005.oct
                ao2010.sep
                ao2011.sep
                ls2012.oct
                ls2014.aug)
  savelog=ats
}
arima{model=(0,1,3)}
outlier{types=(AO LS TC) span=(2010.dec,) critical=4.0 print=fts save=fts}
estimate{maxiter=500 savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x9 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x9)
  sigmalim=(1.5 3.0)
  appendfcst=yes
  #savelog=(m1 m7 m8 m9 m10 m11 q q2 fd8)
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

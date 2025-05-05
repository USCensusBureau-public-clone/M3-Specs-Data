series{
  title='U33JUO - Turbine and Generator Mfg'
  name=U33JUO
  file='u33juo.dat'
  format='datevalue'
  modelspan=(2002.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{function=log savelog=atr}
regression{
  variables=(seasonal
               tc2003.feb
               tc2003.dec
               tc2004.mar
               ls2004.aug
               ls2005.feb
               ls2005.jun
               ls2005.dec
               tc2006.dec
               ls2007.oct
               ao2007.nov
               tc2008.mar
               ao2008.nov
               ls2009.sep
               tc2010.may
               ls2010.dec
               tc2011.apr
               tc2011.oct)
  savelog=ats
}
arima{model=(3,1,0)}
outlier{types=(AO LS TC) span=(2010.dec,) critical=4.0 print=fts save=fts}
estimate{maxiter=500 savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x9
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

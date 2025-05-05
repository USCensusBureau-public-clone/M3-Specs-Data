series{
  title='U34IUO - Search and Navigation Equip Mfg, Nondef'
  name=U34IUO
  file='u34iuo.dat'
  format='datevalue'
  modelspan=(2002.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{function=log savelog=atr}
regression{
  variables=(seasonal
                 tdstock[28]
                 ao2002.sep
                 tc2003.feb
                 ls2003.may
                 tc2003.oct
                 ls2004.dec
                 ls2006.feb
                 ao2006.nov
                 ls2007.apr
                 ls2008.nov
                 ao2009.mar
                 ls2010.sep
                 tc2011.mar)
  savelog=ats
}
arima{model=(4,1,0)}
outlier{types=(AO LS TC) span=(2010.dec,) critical=4.0 print=fts save=fts}
estimate{maxiter=500 savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x5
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

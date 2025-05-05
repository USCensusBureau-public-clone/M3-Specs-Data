series{
  title='U35DTI - Battery Mfg'
  name=U35DTI
  file='u35dti.dat'
  format='datevalue'
  modelspan=(2003.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{function=log savelog=atr}
regression{
  variables=(tdstock[28]
                tc2006.sep
                ls2007.aug
                ls2008.jul
                ls2008.oct
                ls2009.oct)
  savelog=ats
}
arima{model=(1,1,0)(0,1,1)}
outlier{types=(AO LS TC) span=(2010.dec,) critical=4.0 print=fts save=fts}
estimate{maxiter=500 savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=x11default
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

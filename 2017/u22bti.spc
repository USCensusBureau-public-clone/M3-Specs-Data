series{
  title='U22BTI - Paperboard Container Mfg'
  name=U22BTI
  file='u22bti.dat'
  format='datevalue'
  modelspan=(2002.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{function=log savelog=atr}
regression{
  variables=(seasonal
                tdstock[28]
                ls2002.sep
                ao2003.mar
                tc2004.mar
                ao2004.sep
                ls2007.mar
                ls2008.dec
                ls2009.jan
                tc2010.dec
                LS2010.JUL
                ls2014.may
                ls2014.dec
                ls2015.apr)
  savelog=ats
}
arima{model=(2,1,0)}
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

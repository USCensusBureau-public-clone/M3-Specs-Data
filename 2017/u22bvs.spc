series{
  title='U22BVS - Paperboard Container Mfg'
  name=U22BVS
  file='u22bvs.dat'
  format='datevalue'
  modelspan=(2004.jan,)
  type=flow
}
spectrum{savelog=peaks}
transform{function=log savelog=atr}
regression{
  variables=(td
                ls2008.nov
                ao2009.jan
                ao2009.feb
                ls2014.may
                ls2014.dec
   ao2006.dec
   ls2006.may
   ao2010.apr
   ls2005.jul
)
   savelog=ats
}
arima{model=(2,1,0)(1,1,0)}
outlier{types=(AO LS TC) span=(2010.dec,) critical=4.5 print=fts save=fts}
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

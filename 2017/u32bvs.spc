series{
  title='U32BVS - Cutlery and Handtool Mfg'
  name=U32BVS
  file='u32bvs.dat'
  format='datevalue'
  modelspan=(2003.jan,)
  type=flow
}
spectrum{savelog=peaks}
transform{function=log savelog=atr}
regression{
  variables=(td
                ls2003.dec
                ao2005.jan
                ao2005.feb
                tc2007.jan
                ls2008.aug
                ao2010.apr
                ls2011.sep
                tc2013.apr
                ao2014.jun)
  savelog=ats
}
arima{model=(2,1,0)(1,1,0)}
outlier{types=(AO LS TC) span=(2010.dec,) critical=4.5 print=fts save=fts}
estimate{maxiter=500 savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x3 s3x5 s3x3 s3x5 s3x5 s3x3 s3x5 s3x5 s3x3 s3x3 s3x5 s3x5)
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

series{
  title='U33HUO - Ventilation, Heating, AC and Refrigeration'
  name=U33HUO
  file='u33huo.dat'
  format='datevalue'
  modelspan=(1998.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(tdstock[28]
                ls2005.nov
                ls2005.aug
                ls2004.dec
                tc2007.feb
                ls2007.jan
                ao2008.jan
                tc2008.mar
                ls2012.aug)
  savelog=ats
}
arima{model=(0,1,4)(1,1,0)}
outlier{types=(AO LS TC) span=(2014.dec,) critical=4.0 print=fts save=fts}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x3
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

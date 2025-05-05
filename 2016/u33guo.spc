series{
  title='U33GUO - Photographic Equip Mfg'
  name=U33GUO
  file='u33guo.dat'
  format='datevalue'
  modelspan=(1997.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(tc1999.sep
                ao2000.sep
                ao2000.dec
                tc2001.jul
                ao2002.may
                ls2003.feb
                ls2005.sep
                ao2006.aug
                tc2006.dec
                tc2008.jan
                tc2014.jul)
   savelog=ats
}
arima{model=(3,1,0)(0,1,1)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x5
  sigmalim=(1.5 3.0)
  appendfcst=yes
  savelog=all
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
  savelog=all
}

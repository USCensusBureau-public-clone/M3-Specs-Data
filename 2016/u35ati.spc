series{
  title='U35ATI - Electric Lighting Equip Mfg'
  period=12
  name=U35ATI
  file='u35ati.dat'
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
  variables=( ls2000.apr
                ao2000.dec
                tc2001.jan
                ls2006.jan
                ao2006.aug
                ao2007.apr
                ls2007.jun
                ao2008.mar
                ls2009.mar
                ao2009.jun
                LS2010.Aug
                ls2010.sep
                AO2012.jan
                AO2012.AUG
                LS2012.DEC
                AO2013.SEP )
  savelog=ats
}
arima{model=(3,1,0)(1,1,0)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x5
  sigmalim=(1.5 3.0)
  appendfcst=yes
  savelog=all
  print=default
}
slidingspans{
  outlier=keep
  savelog=percent
  print=(percent yypercent)
}
history {
  estimates=( sadj sadjchng fcst trend )
  target=final
  fixmdl=no
  savelog=all
}

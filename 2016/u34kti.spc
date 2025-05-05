series{
  title='U34KTI - Electromedical, Measuring, and Control INstrument Mfg'
  period=12
  name=U34KTI
  file='u34kti.dat'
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
  variables=(  tdstock[28]
                 tc1997.dec
                 ls1998.jun
                 ao1999.nov
                 tc2001.jan
                 tc2001.may
                 ls2001.sep
                 tc2002.dec
                 ls2003.apr
                 tc2004.jan
                 ls2007.jul
                 ls2010.jan
                 ls2012.jun )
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

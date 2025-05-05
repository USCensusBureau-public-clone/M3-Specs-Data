series{
  title='U34FTI - Audio and Video Equip Mfg'
  name=U34FTI
  file='u34fti.dat'
  format='datevalue'
  modelspan=(2006.jan,)
  type=stock
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(ao2009.sep
    tc2009.dec
    ao2012.nov
    tc2015.jun
    ls2016.sep
    ls2016.dec
  ao2017.dec)
  savelog=ats
}
arima{model=(0,1,2)(0,1,1)}
outlier{types=(AO LS TC) span=(2017.dec,) critical=4.0 print=fts save=fts}
estimate{maxiter=500 print=default savelog=aicc}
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

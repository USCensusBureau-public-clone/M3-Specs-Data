series{
  title='U21ATI - Wood Building and Mobile Home Mfg'
  period=12
  name=U21ATI
  file='your file location'
  format='datevalue'
  span=(1997.jan,)
  modelspan=(2010.jan,)
  type=stock
    comptype=add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(seasonal
      ls2010.may
      tc2012.dec
      tc2015.feb)
  savelog=ats
}
arima{model=(4,1,0)}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x9
  sigmalim=(1.5 3.0)
  appendfcst=yes
  savelog=all
  save=(d11 d16)
  print=default
}
outlier{
    types=(AO LS TC)
        span=(2018.dec,)
        critical=4.0
        print=fts
        save=fts
}

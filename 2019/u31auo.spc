
series{
  title='U31AUO - Iron and Steel Mills Ferrous Ferroalloy Steel Product Mfg'
  period=12
  name=U31AUO
  file='your file location'
  format='datevalue'
  span=(1997.jan,)
  modelspan=(2009.jan,)
  type=stock
    comptype=add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(tdstock[28]
                ls2009.mar
                ls2009.jun
                ao2010.oct
                ao2013.jan)
  savelog=ats
}
arima{model=(1,1,0)(1,1,0)}
estimate{maxiter=500 print=default savelog=aicc}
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
outlier{
    types=(AO LS TC)
        span=(2018.dec,)
        critical=4.0
        print=fts
        save=fts
}

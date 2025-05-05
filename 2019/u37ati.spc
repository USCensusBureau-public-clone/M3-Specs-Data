series{
  title='U37ATI - Household Furniture and Kitchen Cabs Mfg'
  period=12
  name=U37ATI
  file='your file location'
  format='datevalue'
  span=(1997.jan,)
  modelspan=(2011.jan,)
  type=stock
    comptype=add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(ls2012.apr
                tc2013.feb
                tc2015.feb
      ao2015.apr)
  savelog=ats
}
arima{model=(4,1,0) (0,1,1)}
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
outlier{
    types=(AO LS TC)
        span=(2018.dec,)
        critical=4.0
        print=fts
        save=fts
}

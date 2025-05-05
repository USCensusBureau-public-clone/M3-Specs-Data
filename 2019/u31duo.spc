series{
  title='U31DUO - Nonferrous Metal Foundries'
  period=12
  name=U31DUO
  file='your file location'
  format='datevalue'
  span=(1997.jan,)
  modelspan=(2004.jan,)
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
                ls2006.jul
                ls2006.nov
                ao2008.oct
                ao2010.sep)
  savelog=ats
}
arima{model=(0,1,4)}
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

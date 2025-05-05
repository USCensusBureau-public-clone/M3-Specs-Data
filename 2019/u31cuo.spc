series{
  title='U31CUO - Ferrous Metal Foundries'
  period=12
  name=U31CUO
  file='your file location'
  format='datevalue'
  span=(1997.jan,)
  modelspan=(2008.jan,)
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
                tc2008.nov
                ls2009.feb
                ls2009.oct
                ls2015.mar)
  savelog=ats
}
arima{model=(2,1,0)}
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

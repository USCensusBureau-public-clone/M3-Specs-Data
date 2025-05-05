 series{
  title='U13ATI - Textile Mills'
  period=12
  name=U13ATI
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
  variables=(seasonal
                ls2009.oct
  tc2018.dec
)
  savelog=ats
}
arima{model=(4,1,0)}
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

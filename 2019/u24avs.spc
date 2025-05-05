series{
  title='U24AVS - Petroleum Refineries'
  period=12
  name=U24AVS
  file='your file location'
  format='datevalue'
  span=(1997.jan,)
  modelspan=(2010.jan,)
  type=flow
    comptype=add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(
  ls2014.dec
                tc2016.jan
                ls2016.dec
                ao2015.jan
)
  savelog=ats
}
arima{model=(3,1,0)(0,1,1)}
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

series{
  title='U23SMI - Printing'
  period=12
  name=U23SMI
  file='your file location'
  format='datevalue'
  span=(1997.jan,)
  modelspan=(2009.jan,)
  type=stock
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(seasonal
                ls2009.apr
                ao2011.dec
                ao2012.dec
                tc2012.apr
                ls2013.jul
                ls2013.nov
)
  savelog=ats
}
arima{model=(2,1,0)}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x9 s3x9 s3x5 s3x5 s3x9 s3x5 s3x9 s3x9 s3x5 s3x5 s3x9 s3x9)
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

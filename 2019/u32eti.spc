series{
  title='U32ETI - Small Arms and Ordnance Mfg, Defense'
  period=12
  name=U32ETI
  file='your file location'
  format='datevalue'
  span=(1997.jan,)
  modelspan=(2007.jan,)
  type=stock
    comptype=add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(tc2011.jan
                ao2011.dec
                ao2012.nov
      ls2013.dec)
  savelog=ats
}
arima{model=(0,1,4) (0,1,1)}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x9 s3x3 s3x3 s3x3 s3x3 s3x3
               s3x5 s3x5 s3x3 s3x3 s3x3 s3x5)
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

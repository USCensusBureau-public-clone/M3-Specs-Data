series{
  title='U33GVS - Photographic Equip Mfg'
  period=12
  name=U33GVS
  file='your file location'
  format='datevalue'
  span=(1997.jan,)
  type=flow
  modelspan=(2003.jan,)
    comptype=add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function=log
  savelog=atr
}
regression{
  variables=( td
                ao2009.jan
         tc2009.mar
)
    savelog=ats
}
arima{model=(0,1,1)(1,1,0)}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=( s3x5 s3x5 s3x5 s3x9 s3x5 s3x5
   s3x5 s3x5 s3x9 s3x5 s3x5 s3x5)
  sigmalim=(1.8 2.8)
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

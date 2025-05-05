series{
  title='U36KVS - Railroad Rolling Stock'
  period=12
  name=U36KVS
  file='your file location'
  format='datevalue'
 span=(1997.jan,)
   modelspan=(2010.dec,)
  type=flow
    comptype=add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function=log
  savelog=atr
}
regression{
  variables=( td
                ao2015.jan
)
  savelog=ats
}
   arima{model=(2,1,0)(0,1,1)}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
    seasonalma=(s3x3 s3x3 s3x3 s3x5 s3x9 s3x3 s3x3 s3x9 s3x3 s3x9 s3x9 s3x3)
     sigmalim=(2.0 4.0)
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

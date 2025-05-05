series{
  title='U36HVS: Nondefense Aircraft Parts'
  period=12
  name=U36HVS
  file='your file location'
  format='datevalue'
 span=(1997.jan,)
   modelspan=(2002.jan,)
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
               ao2002.feb
                 ao2004.dec
                 tc2003.feb
                 tc2012.jul
                 tc2005.aug
)
   savelog=ats
}
   arima{model=(2,1,0)(0,1,1)}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x5 s3x5 s3x9 s3x5 s3x5 s3x3 s3x3 s3x9 s3x5 s3x3 s3x9 s3x3)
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

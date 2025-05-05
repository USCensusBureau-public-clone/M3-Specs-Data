series{
  title='U34LVS - Mfg and Reproducing Magnetic and Optical Media'
  period=12
  name=U34LVS
  file='your file location'
  format='datevalue'
 span=(1997.jan,)
  modelspan=(2009.jan,)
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
     tc2015.apr
)
   savelog=ats
}
arima{model=(4,1,0)(1,1,0)}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x5 s3x5 s3x3 s3x9 s3x5 s3x5 s3x5 s3x5 s3x3 s3x5 s3x3 s3x3)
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

series{
  title='U36LVS - Ship and Boat Building Non-defense'
  period=12
  name=U36LVS
  file='your file location'
  format='datevalue'
 span=(1997.jan,)
   modelspan=(2004.dec,)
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
  tc2005.jan
  tc2006.aug
  ls2010.dec
  ao2014.feb
)
  savelog=ats
}
   arima{model=(4,1,0)(1,1,0)}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x9 s3x9 s3x5 s3x5 s3x9 s3x5 s3x9 s3x9 s3x9 s3x5 s3x9 s3x9)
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

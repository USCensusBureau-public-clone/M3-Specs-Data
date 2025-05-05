series{
  title='U36JUO - Missile, Space Veh and Parts Mfg, Def'
  period=12
  name=U36JUO
  file='your file location'
  format='datevalue'
  span=(1997.jan,)
  modelspan=(2006.jan,)
  type=stock
    comptype=add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(
               tdstock[28]
  ao2006.dec
  tc2010.apr
  ls2012.apr
  ls2018.sep
  ls2014.feb
  ao2014.mar
)
  savelog=ats
}
arima{model=(4,1,0)(0,1,1)
}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=
           (s3x3 s3x3 s3x3 s3x3 s3x3 s3x3
           s3x3 s3x3 s3x3 s3x3 s3x3 s3x3)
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

series{
  title='U32FVS - Small Arms and Ordnance Mfg, Defense'
  period=12
  name=U32FVS
  file='your file location'
  format='datevalue'
 span=(1997.jan,)
  modelspan=(2007.jul,)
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
      seasonal
                tc2010.feb
                ao2013.mar
                ao2015.feb
)
   savelog=ats
}
   arima{model=(3,1,0)}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x5 s3x9 s3x3 s3x5 s3x9 s3x5
     s3x5 s3x9 s3x3 s3x5 s3x9 s3x5)
  sigmalim=(1.5 2.5)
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

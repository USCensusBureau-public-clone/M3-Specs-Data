series{
  title='U35EVS - Other Electrical Equip, Appliance Mfg'
  period=12
  name=U35EVS
  file='your file location'
 span=(1997.jan,)
 format='datevalue'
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
  variables=( td
               ao2013.dec
)
     savelog=ats
}
  arima{model=(2,1,0) (0,1,1)}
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

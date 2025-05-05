series{
  title='U33KTI - Other Power Transmission Equip Mfg'
  period=12
  name=U33KTI
  file='your file location'
  format='datevalue'
  span=(1997.jan,)
  modelspan=(2010.jan,)
  type=stock
    comptype=add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(ao2013.may
      ao2013.nov
                ls2014.apr
  tc2019.feb
)
  savelog=ats
}
arima{model=(0,1,3) (0,1,1)}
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

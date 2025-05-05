series{
  title='U36ITI - Aircraft Engine and Parts Mfg, Defense'
  period=12
  name=U36ITI
  file='your file location'
  format='datevalue'
  span=(1997.jan,)
  modelspan=(2011.jan,)
  type=stock
    comptype=add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(tdstock[28]
                ls2011.jun
      tc2011.sep
      ao2013.jul
      ao2017.jan)
  savelog=ats
}
arima{model=(0,1,3) (1,1,0)}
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

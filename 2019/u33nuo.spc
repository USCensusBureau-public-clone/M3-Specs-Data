series{
  title='U33NUO - All Other Machinery Mfg'
  period=12
  name=U33NUO
  file='your file location'
  format='datevalue'
  span=(1997.jan,)
  modelspan=(2007.jan,)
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
                ls2013.dec
                ls2017.sep
                ls2017.nov)
  savelog=ats
}
arima{model=(3,1,0)(0,1,1)}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x9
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

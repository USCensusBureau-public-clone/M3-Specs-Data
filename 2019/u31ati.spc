series{
  title='U31ATI - Iron and Steel Mills, Ferrous, Ferroalloy and Steel Prods'
  period=12
  name=U31ATI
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
  variables=(seasonal
                tdstock[31]
      ls2016.jan)
  savelog=ats
}
arima{model=(3,1,0)}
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

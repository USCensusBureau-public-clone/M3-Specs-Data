series{
  title='U31BVS - Alumina, Aluminum and Nonferrous Metal Prod and Processing'
  period=12
  name=U31BVS
  file='your file location'
  format='datevalue'
  span=(1997.jan,)
  modelspan=(2003.jan,)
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
                ls2008.dec
                ls2008.oct
                ls2009.jul
                tc2008.oct
)
  savelog=ats
}
arima{model=(0,1,4)(0,1,1)}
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

series{
  title='U27SFI - Nonmetallic Mineral Prods'
  period=12
  name=U27SFI
  file='your file location'
  format='datevalue'
  span=(1997.jan,)
  modelspan=(2005.jan,)
  type=stock
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(tdstock[28]
                seasonal
                ao2005.jan
                tc2005.jul
                tc2008.dec
                ao2014.feb
)
  savelog=ats
}
arima{model=(3,1,0)}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x9 s3x5 s3x9 s3x5 s3x5 s3x3 s3x3 s3x3 s3x9 s3x5 s3x3 s3x3)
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

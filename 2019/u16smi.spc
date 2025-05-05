series{
  title='U16SMI - Leather and Allied Prods'
  period=12
  name=U16SMI
  file='your file location'
  format='datevalue'
  span=(1997.jan,)
  modelspan=(2002.jan,)
  type=stock
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(seasonal
                tdstock[28]
                tc2002.feb
                TC2006.Feb
                ls2009.jan
                ao2010.nov
                LS2012.AUG
                ao2012.oct)
  savelog=ats
}
arima{model=(0,1,1)}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x3 s3x5 s3x9 s3x5 s3x9 s3x3 s3x9 s3x9 s3x9 s3x5 s3x9 s3x5)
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

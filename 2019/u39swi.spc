series{
  title='U39SWI - Miscellaneous Prods'
  period=12
  name=U39SWI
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
                tc2003.mar
                ls2003.jul
                ls2003.sep
                ls2004.apr
                ls2004.oct
                ao2005.jan
                tc2005.apr
                ls2013.jul
                ao2013.sep
)
  savelog=ats
}
arima{model=(0,1,4)}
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

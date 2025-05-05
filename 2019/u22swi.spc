series{
  title='U22SWI - Paper Products'
  period=12
  name=U22SWI
  file='your file location'
  format='datevalue'
 span=(1997.jan,)
 modelspan=(2004.jan,)
  type=stock
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(seasonal tdstock[28]
               ls2004.feb
               ao2007.dec
               tc2008.dec
               ls2008.dec
               ls2009.feb
               ls2009.jul
               ao2014.oct
)
  savelog=ats
}
arima{model=(0,1,3)}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=(s3x3 s3x3 s3x5 s3x9 s3x9 s3x9 s3x9 s3x9 s3x9 s3x3 s3x3 s3x3)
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

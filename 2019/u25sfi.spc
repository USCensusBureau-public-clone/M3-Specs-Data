series{
  title='U25SFI - Basic Chemicals'
  period=12
  name=U25SFI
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
  variables=(
               tc2008.sep
               ls2008.dec
               ao2009.dec
               ao2011.mar
)
  savelog=ats
}
arima{model=(3,1,0) (0,1,1)}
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

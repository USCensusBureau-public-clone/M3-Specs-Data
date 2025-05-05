series{
  title='U32GVS - Other Fabricated Metal Mfg'
  period=12
  name=U32GVS
  file='your file location'
  format='datevalue'
 span=(1997.jan,)
 modelspan=(2005.jan,)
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
                ls2009.apr
                ao2011.mar
                tc2005.jul
                ls2008.dec
)
  savelog=ats
}
arima{model=(3,1,0)(0,1,1)}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x3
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

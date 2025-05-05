series{
  title='U34IVS - Search and Navigation Equip Mfg, Nondefense'
  period=12
  name=U34IVS
  file='your file location'
  format='datevalue'
 span=(1997.jan,)
  modelspan=(2006.jan,)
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
                tc2007.jan
                ls2007.apr
                ao2008.jan
                ls2010.sep
)
   savelog=ats
}
  arima{model=(2,1,0)(0,1,1)}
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

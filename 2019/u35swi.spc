series{
  title='U35SWI - Electrical Equip, Appliances, Components'
  period=12
  name=U35SWI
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
  variables=(seasonal ao2004.oct
                tc2006.aug
                ao2006.dec
                tc2007.aug
                ls2007.nov
                ao2008.jun
                ls2009.jan
                AO2014.SEP)
  savelog=ats
}
arima{model=(3,1,0)
}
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

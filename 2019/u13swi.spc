series{
  title='U13SWI - Textile Mills'
  period=12
  name=U13SWI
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
               tc2002.sep
               ls2007.mar
               ao2008.feb
               ao2008.jun
               ao2008.dec
               ls2009.jan
               ao2014.jan)
  savelog=ats
}
arima{model=(0,1,3)}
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

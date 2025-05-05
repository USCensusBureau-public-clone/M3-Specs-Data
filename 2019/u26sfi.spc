series{
  title='U26SFI - Plastics and Rubber Prods'
  period=12
  name=U26SFI
  file='your file location'
  format='datevalue'
 span=(1997.jan,)
 modelspan=(2007.jan,)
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
                ls2007.dec
                tc2008.aug
                ls2008.dec
                tc2008.dec
                ls2011.jun
)
  savelog=ats
}
arima{model=(3,1,0)}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=x11default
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

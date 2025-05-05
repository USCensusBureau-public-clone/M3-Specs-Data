series{
  title = 'U34EUO - Communications Equip Mfg, Def'
  period = 12
  name = U34EUO
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2014.jan,)
  type=stock 
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( tdstock[28]
                ls2019.dec
                ls2020.mar
                ls2021.jun
                ao2021.aug )
                
  savelog= ats
}

arima{model = (4,1,0)(1,1,0) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x3 s3x3 s3x3 s3x5 s3x3 s3x5 s3x3 s3x3 s3x5 s3x5 s3x5 s3x5)
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}




outlier{
    types=(AO LS TC) 
    span=(2022.dec,) 
    critical=4.0 
    print=fts 
    save=fts
}

series{
  title = 'U34AVS: Electronic Computers'
  period = 12
  name = U34AVS
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2013.jan,)
  type=flow 
  comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( td
                ao2013.jul
                ao2014.jun
                ls2015.mar
                ls2015.jun )             

  savelog= ats
}

arima{model = (0,1,4)(1,1,0)} 





estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma = (s3x3 s3x5 s3x3 s3x5 s3x5 s3x3 s3x3 s3x3 s3x3 s3x3 s3x5 s3x3)
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}









outlier{
    types=(AO LS TC) 
    span=(2022.dec,) 
    critical= 4.5 
    print=fts 
    save=fts
}

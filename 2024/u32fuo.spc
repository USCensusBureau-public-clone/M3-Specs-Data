series{
  title = 'U32FUO - Small Arms and Ordnance Mfg, Def'
  period = 12
  name = U32FUO
  file = ' put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2016.jan,)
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
                ls2016.jul
                ao2018.dec
                ao2020.sep
                tc2023.oct )
                
  savelog= ats
}

arima{model = (0,1,3)(1,1,0) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x5 s3x9 s3x3 s3x3 s3x5 s3x5 s3x9 s3x9 s3x9 s3x5 s3x5 s3x5)
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}

outlier{
    TYPES=(AO LS TC)
    PRINT=FTS
    SAVE=FTS
    span = ( 2023.DEC, )
}




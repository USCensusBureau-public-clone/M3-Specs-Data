series{
  title = 'U33MUO - Material Handling Equip Mfg'
  period = 12
  name = U33MUO
  file = ' put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2012.jan,)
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
                ao2012.dec
                ls2014.mar
                tc2014.may
                ls2015.aug )
                
  savelog= ats
}

arima{model = (1,1,0)(0,1,1) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x9 s3x5 s3x5 s3x5 s3x5 s3x9 s3x5 s3x5 s3x5 s3x5 s3x5 s3x3)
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




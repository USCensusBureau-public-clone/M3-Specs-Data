series{
  title = 'U36MUO - Ship and Boat Bldg, Def'
  period = 12
  name = U36MUO
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2013.jan,)
  type=stock 
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( seasonal
                tdstock[28]
                tc2014.apr
                ao2016.feb
                ls2016.dec )
                
  savelog= ats
} 

arima{model = (0,1,3) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x9 s3x9 s3x5 s3x5 s3x9 s3x5 s3x5 s3x9 s3x5 s3x9 s3x5 s3x5)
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
    span = (2021.dec, )
    critical = 4.0
}




series{
  title = 'U32BVS - Cutlery and Handtool Mfg' 
  period = 12
  name = U32BVS
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2012.jan,) 
  type=flow 
  comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = (  
               ao2020.jan
               ao2020.apr
              )
                               
                               
  savelog= ats
}

arima{model = (2,1,0)(0,1,1)} 






estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=s3x5
  sigmalim=(1.8 2.8)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}


outlier{
    TYPES= (AO LS TC)
    PRINT=FTS
    SAVE=FTS
    span = (2020.DEC, )
    critical = 4.5
}




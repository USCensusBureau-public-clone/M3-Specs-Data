series{
  title = 'U22BVS - Paperboard Container Mfg' 
  period = 12
  name = U22BVS
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2012.mar,) 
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
                seasonal 
                ls2014.may
                ls2014.dec 
                tc2020.apr		
              )
                
    savelog= ats
}


arima{model = (0,1,4) }



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma = s3x5
  sigmalim= (1.5 3.0)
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




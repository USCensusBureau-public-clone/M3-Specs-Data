series{
  title = 'U36BVS: Lt. Trucks and Util. Vehs.'
  period = 12
  name = U36BVS
  file = 'put your file here'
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
  variables = ( td  
                tc2020.jul
                ao2018.may    
                ao2020.apr
		    ao2020.may
		    tc2020.mar
                ao2021.may
                ao2021.apr
               ) 
                
      
  savelog= ats
}


arima{model = (2,1,0) (0,1,1)} 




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
    critical = 4.5
    span = (2021.dec, )
}



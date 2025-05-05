series{
  title = 'U36MVS - Ship and Boat Building, Defense' 
  period = 12
  name = U36MVS
  file = ' put your file here'
  format = 'datevalue'
  span= (1997.jan,)  
  modelspan=(2011.jan,)  
  type=flow 
  comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{ 
  variables = ( seasonal
                ao2012.dec  
                ls2014.feb
                tc2016.may )

            
                                
  
  savelog= ats
}

arima{model = (2,1,0)}





estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= s3x9
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}



outlier{
    TYPES= (AO LS TC)
    CRITICAL= 4.0
    PRINT=FTS
    SAVE=FTS
    span = ( 2023.DEC, )
}



series{   
  title = U12BVS   
  period = 12   
  name = U12BVS   
  file = ' put your file here'  
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2010.jul,)    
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
                 ao2020.mar
                 ao2020.apr
                 tc2015.jul           
                 ao2012.jun
                 ao2020.jul
)
    
  savelog= ats

}

arima{model = (0,1,1)(0,1,1) } 
 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{ seasonalma = (s3x5 )
    sigmalim= (1.8 2.8)
    appendfcst=yes
    save=(d11 d16)
    type= trend 
    print=default
}




outlier{
    TYPES= (AO LS TC)
    CRITICAL= 4.5
    PRINT=FTS
    SAVE=FTS
    span = ( 2023.DEC, )
}



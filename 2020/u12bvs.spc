series{   
  title = U12BVS   
  period = 12   
  name = U12BVS   
  file = add your own file  
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2001.jan,)
   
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
                        LS2002.feb
                 AO2009.Mar
                 AO2012.Jun
                 AO2009.Feb
)
    
  savelog= ats

}

arima{model = (0,1,1)(0,1,1) } 
 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  sigmalim= (1.5 2.5)
  type= trend 
  print=default
}




outlier{
    TYPES=(AO LS TC)
    SPAN=(2019.DEC,)
    CRITICAL= 4.5
    PRINT=FTS
    SAVE=FTS
}









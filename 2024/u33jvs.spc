series{   
  title = 'U33JVS: Turbines and Generators'   
  period = 12   name = U33JVS 
  file = ' put your file here' 
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(1997.jul,)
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
                   ls2002.dec 
                 )
   
  savelog= ats
}


arima{model = (0,1,4)(0,1,1) } 




estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  save=(d11 d16)
  type= trend 
  print=default
}


outlier{
    TYPES= (AO LS TC)
    CRITICAL= 4.0
    PRINT=FTS
    SAVE=FTS
    span = ( 2023.DEC, )
}




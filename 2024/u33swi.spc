series{
  title = 'U33SWI - Machinery' 
  period = 12
  name = U33SWI
  file = ' put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2011.jan,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
} 
regression{
  variables = ( seasonal 
                tdstock[28]
                tc2016.jan
                ls2022.jan
                
 )
		    
                             
  savelog= ats
}

arima{model = (3,1,0)} 




estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= X11DEFAULT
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

series{
  title = 'U26SWI - Plastics and Rubber Prods'
  period = 12
  name = U26SWI
  file = add your own file
  modelspan=(2003.jan,) 
  span= (1997.jan,)
  format = 'datevalue'
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
} 
regression{
  variables = ( seasonal 
                ao2007.dec   
                ao2011.mar
                ao2011.apr 
                ls2011.jun
                ao2020.mar
   )
               
  savelog= ats
}

arima{model = (3,1,0) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=s3x5
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}





outlier{
    TYPES=(AO LS TC)
    SPAN=(2019.DEC,)
    CRITICAL= 4.0
    PRINT=FTS
    SAVE=FTS
}

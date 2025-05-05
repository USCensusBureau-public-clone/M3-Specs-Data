series{
  title = 'U25AVS - Pesticide, Fertilizer, and Other Agri Chem Mfg'
  period = 12
  name = U25AVS
  file = add your own file
  modelspan=(2005.jan,) 
  span= (1997.jan,)
  format = 'datevalue'
  type=flow 
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log 
  savelog= atr
}
regression{
  variables = (td   
               ao2009.oct
               tc2010.may
               tc2012.may )  
                                          
  savelog= ats
}

arima{model = (0,1,4) (1,1,0) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x9 s3x3 s3x5 s3x5 s3x3 s3x5 s3x3 s3x3 s3x3 s3x5 s3x5 s3x5)
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}





outlier{
    TYPES=(AO LS TC)
    SPAN=(2019.DEC,)
    CRITICAL= 4.5
    PRINT=FTS
    SAVE=FTS
}




series{
  title = 'U34SMI - Computers and Electronic Prods'
  period = 12
  name = U34SMI
  file = add your own file
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2008.jan,) 
  type=stock  
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
} 
regression{
  variables = (  
               ao2009.feb ls2009.sep
               tc2010.mar 

) 
               
       
  savelog= ats
}

arima{model = (3,1,0) (0,1,1) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= s3x5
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

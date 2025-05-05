series{
  title = 'U25AVS - Pesticide, Fertilizer, and Other Agri Chem Mfg'
  period = 12
  name = U25AVS
  file = 'put your file here'
   span= (1997.jan,)
   modelspan=(2006.jan,) 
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
               tc2012.may 
               ao2007.mar
              )  
                                          
    savelog= ats
}

arima{model = (0,1,4) (0,1,1) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma = s3x3
  sigmalim= (1.2 2.5)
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




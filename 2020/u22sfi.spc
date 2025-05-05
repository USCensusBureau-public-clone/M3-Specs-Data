series{
  title = 'U22SFI - Paper Products' 
  period = 12
  name = U22SFI
  file = add your own file
  format = 'datevalue'
 span= (1997.jan,)
 modelspan=(2006.jan,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( tdstock[28]  
                ao2007.dec  
                TC2008.NOV
                tc2008.oct 
                tc2010.mar 
                LS2012.DEC
                ls2015.apr 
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

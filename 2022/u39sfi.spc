series{
  title = 'U39SFI - Miscellaneous Prods' 
  period = 12
  name = U39SFI
  file = 'put your file here'
  format = 'datevalue'
 span= (1997.jan,)
 modelspan=(2014.jan,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
}
regression{
  variables = (  
                tdstock[28]
                tc2014.apr
                ao2015.may
                ao2017.may
		    ls2021.jan 
                tc2021.jun
   )

  savelog= ats
}

arima{model = (0,1,4) (0,1,1) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= x11default 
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
    span = (2021.dec, )
    critical = 4.0
}

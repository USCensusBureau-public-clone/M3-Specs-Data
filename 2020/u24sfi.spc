series{
  title = 'U24SFI - Petroleum and Coal Prods'
  period = 12
  name = U24SFI
  file = add your own file
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2003.jan,) 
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
                ls2004.may
                ao2004.dec 
                LS2006.FEB
                tc2008.jun  
                ao2015.mar
                ao2020.mar
 )
                
  savelog= ats
}

arima{model = (3,1,0) } 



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
    SPAN=(2019.DEC,)
    CRITICAL= 4.0
    PRINT=FTS
    SAVE=FTS
}

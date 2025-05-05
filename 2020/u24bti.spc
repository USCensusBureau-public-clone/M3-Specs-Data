series{
  title = 'U24BTI - Asphalt Paving, Roofing and Saturated Mats Mfg'
  period = 12
  name = U24BTI
  file = add your own file
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2003.jan,)
  type=stock   
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( ao2003.dec
		    ao2006.dec
                ls2008.mar
                ls2009.feb ) 
               
  savelog= ats
}

arima{model = (0,1,1)(0,1,1) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=x11default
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

series{
  title = 'U15SWI - Apparel'
  period = 12
  name = U15SWI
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
  variables = ( 
                ao2006.mar
                ls2006.jun         
                ao2008.jan  
                ls2011.sep
                LS2013.JAN ao2013.sep ao2019.mar
	          
 )

  savelog= ats
}

arima{model = (4,1,0) (0,1,1)  } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= s3x3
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

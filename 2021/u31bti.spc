series{
  title = 'U31BTI - Alumina, Aluminum, and Nonferrous Metal Prod and Processing' 
  period = 12
  name = U31BTI
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2004.jan,)
  type=stock  
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( seasonal
                ls2006.may 
                tc2007.may 
		    ls2013.mar )
         
   savelog= ats
}

arima{model = (3,1,0) } 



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
    TYPES= (AO LS TC)
    PRINT=FTS
    SAVE=FTS
    span = (2020.DEC, )
    critical = 4.0
}

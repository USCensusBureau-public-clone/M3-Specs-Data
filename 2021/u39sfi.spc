series{
  title = 'U39SFI - Miscellaneous Prods' 
  period = 12
  name = U39SFI
  file = put your file here
  format = 'datevalue'
 span= (1997.jan,)
 modelspan=(2011.jan,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
}
regression{
  variables = (  seasonal
                ls2012.jan 
                tc2012.feb
                ao2013.sep 
                tc2014.apr
                ao2015.may
                ao2017.may
		    ls2021.jan
   )

  savelog= ats
}

arima{model = (0,1,4) } 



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
    TYPES= (AO LS TC)
    PRINT=FTS
    SAVE=FTS
    span = (2020.DEC, )
    critical = 4.0
}

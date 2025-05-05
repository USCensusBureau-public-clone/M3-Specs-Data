 series{
  title = 'U15SFI - Apparel'
  period = 12
  name = U15SFI
  file = add your own file
  format = 'datevalue'
 span= (1997.jan,)
 modelspan=(2007.jan,)  
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
}
regression{
  variables = (  
                 tc2011.oct 
                 ao2013.dec
                 tc2015.jan
		     tc2015.sep 
                 tc2018.may
 )

  savelog= ats
}

arima{model = (3,1,0) (0,1,1)} 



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

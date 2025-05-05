series{
  title = 'U15SMI - Apparel'
  period = 12
  name = U15SMI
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
  variables = ( seasonal 
                ao2006.may  
                ao2007.dec 
                tc2008.oct  
                ao2013.nov 
                LS2015.JAN  
                tc2015.feb
                tc2015.dec
		    ls2017.jun 
                tc2019.jun )

  savelog= ats
}

arima{model = (3,1,0) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=s3x3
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

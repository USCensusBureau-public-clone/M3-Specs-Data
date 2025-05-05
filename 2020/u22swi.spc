series{
  title = 'U22SWI - Paper Products' 
  period = 12
  name = U22SWI
  file = add your own file
  format = 'datevalue'
 span= (1997.jan,)
 modelspan=(2005.jan,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
}

regression{
  variables = ( seasonal 
               ls2004.feb 
               ao2007.dec
               tc2008.dec
               ls2008.dec
               ls2009.feb
               ls2009.jul
               ao2014.oct  
) 
               
               

  savelog= ats
}

arima{model = (0,1,3) } 




estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
   seasonalma=s3x5 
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

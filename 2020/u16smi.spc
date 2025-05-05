series{
  title = 'U16SMI - Leather and Allied Prods' 
  period = 12
  name = U16SMI
  file = add your own file
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2009.jan,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
}

regression{
  variables = ( 
                LS2009.APR
                ao2010.nov AO2011.FEB
                LS2012.AUG ls2012.jul
                ao2012.oct  
                TC2013.MAR
                tc2017.jun )
                
  savelog= ats
}

arima{model = (0,1,3) (0,1,1) } 



outlier{
    TYPES=(AO LS TC)
    SPAN=(2019.DEC,)
    CRITICAL= 4.0
    PRINT=FTS
    SAVE=FTS
}

estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma = s3x5
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}







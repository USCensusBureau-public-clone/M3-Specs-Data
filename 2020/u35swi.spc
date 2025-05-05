series{
  title = 'U35SWI - Electrical Equip, Appliances, Components'
  period = 12
  name = U35SWI
  file = add your own file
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
  variables = ( 
                AO2012.JAN
                ls2013.jan TC2014.JUN AO2014.SEP 
                tc2015.dec 
                ao2016.jul 
                ls2018.jan )
               
  savelog= ats
}

arima{model = (0,1,2)(0,1,1)
 } 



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

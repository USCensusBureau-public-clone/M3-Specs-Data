series{
  title = 'U36JVS: Missiles and Space Vehs.'
  period = 12
  name = U36JVS
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2006.jun,)  
  type=flow 
  comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( td
                ls2009.feb
                ao2018.apr
                ls2008.dec
                ao2009.dec
                tc2011.mar
                ao2016.jan
              )
                
    savelog= ats
}
  

arima{model = (3,1,0)(0,1,1)  } 





estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
    seasonalma = s3x9   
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
    critical = 4.5
}



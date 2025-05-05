series{
  title = 'U35AVS - Electric Lighting Equip Mfg' 
  period = 12
  name = U35AVS
  file = 'put your file here'
  span= (1997.jan,)
  modelspan=(2011.mar,)
  format = 'datevalue' 
  type=flow 
  comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = (  td    
                ls2020.apr
                ls2012.jun
                TC2013.SEP 
		    ao2014.mar
              )                       
            
   savelog= ats
}

 arima{model = (2,1,0) (1,1,0) } 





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


outlier{
    TYPES= (AO LS TC) 
    CRITICAL= 4.5
    PRINT=FTS
    SAVE=FTS
    span = (2021.dec, )
}



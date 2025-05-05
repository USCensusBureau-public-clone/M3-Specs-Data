series{
  title = 'U34LVS - Mfg and Reproducing Magnetic and Optical Media' 
  period = 12
  name = U34LVS
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2014.jan,)   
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
                tc2015.apr
                ao2018.jun        
                ao2016.dec
                ls2019.jun
                ao2011.jul
                ls2013.aug
               )
                
   savelog= ats
}

arima{model = (0,1,3)(0,1,1) } 







 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= s3x5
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



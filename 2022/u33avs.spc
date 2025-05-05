series{
  title = 'U33AVS - Farm Machinery And Equip Mfg'
  period = 12
  name = U33AVS
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2010.jan,)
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
                seasonal 
                ao2011.aug
	          tc2013.nov
		    tc2014.aug
                tc2013.aug
                ls2012.nov
                ls2011.jul
                tc2020.apr
                          )
                
  savelog= ats
}


  arima{model = (0,1,1) } 





estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= s3x5
  sigmalim= (1.8 2.8)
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







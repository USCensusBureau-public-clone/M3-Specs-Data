series{
  title = 'U33GVS - Photographic Equip Mfg'
  period = 12
  name = U33GVS
  file = ' put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  type=flow 
  modelspan=(2004.jan,) 
  comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( td
                ao2009.jan
                tc2009.mar                
                ao2019.feb )
              
    savelog= ats
}



arima{model = (0,1,1)(1,1,0) } 





estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=(	s3x5 s3x5 s3x5 s3x9 s3x5 s3x5 
			s3x5 s3x5 s3x9 s3x5 s3x5 s3x5)
  sigmalim= (1.8 2.8)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}


outlier{
    TYPES= (AO LS TC)
    PRINT=FTS
    SAVE=FTS
    critical = 4.5
    span = ( 2023.DEC, )
}




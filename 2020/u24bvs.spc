series{
  title = 'U24BVS - Asphalt Paving, Roofing and Saturated Mats Mfg'
  period = 12
  name = U24BVS
  file = add your own file
  format = 'datevalue'
  span= (1997.jan,)
   modelspan=(2008.jan,)

  type=flow 
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = (
                tc2008.feb 
                ao2009.feb 
                ao2009.dec 
               ao2013.jan 

)  

               
  savelog= ats
}
arima{model = (1,0,0) (0,1,1) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=(s3x9 s3x3 s3x3 s3x5 s3x5 s3x5 s3x9 s3x5 s3x9 s3x9 s3x5 s3x3)
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}










outlier{
    TYPES=(AO LS TC)
    SPAN=(2019.DEC,)
    CRITICAL= 4.5
    PRINT=FTS
    SAVE=FTS
}




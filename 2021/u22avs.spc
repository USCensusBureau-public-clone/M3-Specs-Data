series{
  title = 'U22AVS - Pulp, Paper, and paperboard Mills'
  period = 12
  name = U22AVS
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2012.jan,)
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
               td 
               tc2014.dec
               ao2015.sep
               ao2020.feb
               ao2017.may
               ls2012.oct
               tc2015.apr
              )     
  savelog= ats
}



 arima{model = (2,1,0)(0,1,1) } 
 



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





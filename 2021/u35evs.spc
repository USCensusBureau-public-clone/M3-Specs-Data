series{
  title = 'U35EVS - Other Electrical Equip, Appliance Mfg'
  period = 12
  name = U35EVS
  file = put your file here
 span= (1997.jan,)
 format = 'datevalue'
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
  variables = ( td 
               ao2014.oct
               ao2013.dec
               tc2020.apr
               ao2020.apr
              )
                 
     savelog= ats
}
  

arima{model = (0,1,4) (0,1,1) }


 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma = s3x3
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}


outlier{
    TYPES= (AO LS TC)
    SPAN= (2020.DEC, )
    CRITICAL= 4.5
    PRINT=FTS
    SAVE=FTS
}




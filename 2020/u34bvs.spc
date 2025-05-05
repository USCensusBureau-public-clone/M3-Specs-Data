series{
  title = 'U34BVS: Computer Storage Devices'
  period = 12
  name = U34BVS
  file = add your own file
  format = 'datevalue'
  span= (1997.jan,)
   modelspan=(2010.dec,) 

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
             
                AO2012.JUL  
             
                LS2017.SEP
                AO2017.DEC  
                ao2018.mar
                ao2018.sep
            
  
)              
   savelog= ats
}


arima{model = (3,1,0)(0,1,1) }  
 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
   seasonalma=(s3x5 s3x3 s3x5 s3x3 s3x9 s3x3 s3x5 s3x5 s3x3 s3x3 s3x3 s3x3)
   sigmalim= (1.8 3.0)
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




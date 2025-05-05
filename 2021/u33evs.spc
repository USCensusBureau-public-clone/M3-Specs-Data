series{
  title = 'U33EVS - Industrial machinery Mfg'
  period = 12
  name = U33EVS
  file = put your file here
   span= (1997.jan,)
   format = 'datevalue'
   modelspan=(2009.dec,) 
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
                Seasonal
                ls2014.oct
                ls2015.apr
                ls2010.dec
                ao2020.jan
                
              )
                
   savelog= ats
}

arima{model = (2,1,0)} 





estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma = s3x3
  sigmalim= (1.8 2.8)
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




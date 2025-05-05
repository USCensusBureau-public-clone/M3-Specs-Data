series{
  title = 'U36MVS - Ship and Boat Building, Defense' 
  period = 12
  name = U36MVS
  file = put your file here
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
  variables = ( 
		   ao2012.dec
               ao2016.feb
               ao2010.dec
               ao2020.jan
              )                          
  
  savelog= ats
}
    

arima{model = (0,1,2)(0 1 1) }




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




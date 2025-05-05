series{
  title = 'U27ATI - Nonmetallic Mineral Product Mfg'
  period = 12
  name = U27ATI
  file = add your own file
  span= (1997.jan,)
  modelspan=(2002.jan,)  
  format = 'datevalue'
  type=stock  
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( tdstock[28]
                ls2003.nov 
                ao2014.feb )
                      
                
  savelog= ats
}

arima{model = (4,1,0)(0,1,1) }



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= x11default
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}




outlier{
    TYPES=(AO LS TC)
    SPAN=(2019.DEC,)
    CRITICAL= 4.0
    PRINT=FTS
    SAVE=FTS
}

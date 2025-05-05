series{
  title = 'U34BTI - Computer Storage Device Mfg' 
  period = 12
  name = U34BTI
  file = add your own file
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2010.jan,)
  type=stock  
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( tdstock[31]
                tc2015.sep
                ao2018.jul
		    ls2018.nov )              
                
  savelog= ats
}

arima{model = (4,1,0) (0,1,1) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=(s3x9 s3x9 s3x5 s3x3 s3x3 s3x5
			s3x3 s3x9 s3x3 s3x5 s3x3 s3x3)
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

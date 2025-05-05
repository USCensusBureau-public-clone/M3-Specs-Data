series{
  title = 'U32SFI - Fabricated Metal Prods'
  period = 12
  name = U32SFI
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2009.jan,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
}
regression{ 
  variables = ( 
                tdstock[28]        
                ls2009.sep
			ao2010.jan
                LS2014.SEP  
                ao2020.jan

)
                                
  savelog= ats
}

arima{model = (1,1,0)(0,1,1) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=  (s3x5 s3x3 s3x5 s3x3 s3x3 s3x5
                s3x9 s3x5 s3x9 s3x5 s3x5 s3x3)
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
    critical = 4.0
}

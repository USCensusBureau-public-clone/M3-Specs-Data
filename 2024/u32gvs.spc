series{
  title = 'U32GVS - Other Fabricated Metal Mfg'
  period = 12
  name = U32GVS
  file = ' put your file here'
  format = 'datevalue'
  span= (1997.jan,)
   modelspan=(2016.jan,) 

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
                tc2018.jan
                ls2020.mar
                tc2020.apr
                ls2020.jun )

                                 
  savelog= ats
}


arima{model = (0,1,4)(0,1,1) }   





estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x9 s3x3 s3x9 s3x9 s3x9 s3x9 s3x5 s3x5 s3x5 s3x9 s3x5 s3x9)
  sigmalim= (1.5 3.0)
 

  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}


outlier{
    TYPES= (AO LS TC)
    CRITICAL= 4.0
    PRINT=FTS
    SAVE=FTS
    span = ( 2023.DEC, )
}







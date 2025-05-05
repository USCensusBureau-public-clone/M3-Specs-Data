series{
  title = 'U33FVS - Vending, Laundry and Other Machinery'
  period = 12
  name = U33FVS
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2014.jan,) 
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
                ls2015.feb
                ao2017.mar
                tc2020.apr
                ao2021.feb )

  savelog= ats
}


arima{model = (2,1,0)(1,1,0)} 




estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x5 s3x9 s3x5 s3x9 s3x9 s3x5 s3x9 s3x9 s3x3 s3x5 s3x5 s3x9)
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}





outlier{
    types=(AO LS TC) 
    span=(2022.dec,) 
    critical= 4.5 
    print=fts 
    save=fts
}

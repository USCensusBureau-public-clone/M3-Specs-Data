#N:\X-13\data\Simulated\expVar1N180Airline66\y9952.spc was created on 8/7/2009 4:25:19 PM
#Created using X-12 version 0.3s build 139

series{
    title="Run to Generate 1-coef Stock TD[31] and Stock Easter[8](31)"
    file='test360.dat' format='free'
    start=1990.1
    period=12
}
spectrum{savelog=peaks}
transform{function=log}
regression{
    variables=(tdstock1coef[31] Easterstock[8])
    save=rmx
}
arima{model=(3 1 1)(0 1 0)}
forecast{maxlead=60}
estimate{
    print=(roots regcmatrix)
    savelog=(aicc aic bic hq afc)
}
check{print=all savelog=(lbq nrm)}

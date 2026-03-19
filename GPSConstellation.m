startTime = datetime(2021,8,5);
stopTime = startTime + days(1);
sampleTime = 60;                                      % seconds
sc = satelliteScenario(startTime,stopTime,sampleTime);

sat = satellite(sc,"gpsAlmanac.txt","OrbitPropagator","gps");

v = satelliteScenarioViewer(sc);
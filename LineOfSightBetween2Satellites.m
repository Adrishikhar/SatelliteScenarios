startTime = datetime(2020,5,5,0,0,0);
stopTime = startTime + days(1);
sampleTime = 60;                                      
sc = satelliteScenario(startTime,stopTime,sampleTime);

tleFile = "eccentricOrbitSatellite.tle";
sat1 = satellite(sc,tleFile,"Name","Sat1");

semiMajorAxis = 6878137;
eccentricity = 0;
inclination = 20;
RAAN = 0;
argumentOfPeriapsis = 0;
trueAnomaly = 0;

sat2 = satellite(sc,semiMajorAxis, eccentricity,inclination, RAAN, argumentOfPeriapsis,trueAnomaly, "OrbitPropagator","two-body-keplerian", "Name","Sat2")


%%
ac = access(sat1, sat2);
accessIntervals(ac)

play(sc)
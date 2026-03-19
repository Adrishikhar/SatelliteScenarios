startTime = datetime(2021,6,21,8,55,0);
stopTime = startTime + days(5);
sampleTime = 60;                                      % seconds
sc = satelliteScenario(startTime,stopTime,sampleTime);


semiMajorAxis = 6878137;                                                                    % meters
eccentricity = 0;
inclination = 25;                                                                           % degrees
rightAscensionOfAscendingNode = 0;                                                          % degrees
argumentOfPeriapsis = 0;                                                                    % degrees
trueAnomaly = 50;                                                                           % degrees
sat = satellite(sc,semiMajorAxis,eccentricity,inclination,rightAscensionOfAscendingNode, ...
    argumentOfPeriapsis,trueAnomaly, Name="HAPS")

gs = groundStation(sc,Name="Sir Creek", ...
    Latitude=23.9,Longitude=68.8)                 % degrees

g = gimbal(sat)

% pointAt(g,gs);

camSensor = conicalSensor(g,MaxViewAngle=60)
pointAt(g, gs);


ac = access(camSensor,gs)

v = satelliteScenarioViewer(sc);
fieldOfView(camSensor);
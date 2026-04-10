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

for idx = 1:numel(ac)
    [s,time] = accessStatus(ac(idx));
    
    if idx == 1
        % Initialize system-wide access status vector in the first iteration
        systemWideAccessStatus = s;
    else
        % Update system-wide access status vector by performing a logical OR
        % with access status for the current camera-site access
        % analysis
        systemWideAccessStatus = or(systemWideAccessStatus,s);
    end
end

plot(time,systemWideAccessStatus,"LineWidth",2);
grid on;
xlabel("Time");
ylabel("System-Wide Access Status");

accessIntervals(ac)

play(sc)
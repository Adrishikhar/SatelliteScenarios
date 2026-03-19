startTime = datetime(2020,5,12,13,0,0);
stopTime = startTime + hours(6);
sampleTime = 30; % seconds
sc = satelliteScenario(startTime,stopTime,sampleTime);

tleFile = "leoSatelliteConstellation.tle";
sat = satellite(sc,tleFile);

names = sat.Name + " Camera";
cam = conicalSensor(sat, Name=names, MaxViewAngle=45);

siteName = "Treasure Location";
minElevationAngle = 10; % Vary this value
geoSite = groundStation(sc, Name=siteName, MinElevationAngle=minElevationAngle);

ac = access(cam, geoSite);

view = satelliteScenarioViewer(sc, ShowDetails=false);
sat(4).ShowLabel = true;
show(sat(4));

fov = fieldOfView(cam);
accessIntervals(ac)
pointAt(sat,geoSite);

%%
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

%%
n = nnz(systemWideAccessStatus);
systemWideAccessDuration = n*sc.SampleTime;
scenarioDuration = seconds(sc.StopTime - sc.StartTime);
systemWideAccessPercentage = (systemWideAccessDuration/scenarioDuration)*100


%%
play(sc);



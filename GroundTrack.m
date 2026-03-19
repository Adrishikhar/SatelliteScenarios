startTime = datetime(2020, 6, 02, 8, 23, 0);
stopTime = startTime + hours(5);
sampleTime = 60;
sc = satelliteScenario(startTime, stopTime, sampleTime);

sat = satellite(sc, 'threeSatelliteConstellation.tle');

groundTrack(sat, "LeadTime", 1200);

ele1 = orbitalElements(sat(1));
ele2 = orbitalElements(sat(2));
ele3 = orbitalElements(sat(3));

name = ["Madrid Deep Space Communications Complex", ...
        "Canberra Deep Space Communications Complex"];
lat = [40.43139, -35.40139];
lon = [-4.24806, 148.98167];
gs = groundStation(sc, "Name",name, "Latitude",lat, "Longitude",lon);

play(sc);




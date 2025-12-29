I = imread('jeep2.jpg');
G = rgb2gray(I);                 % המרה לגווני אפור
E = edge(G, 'canny');            % זיהוי קצוות

[H, theta, rho] = hough(E);      % התמרת Hough
peaks = houghpeaks(H, 1);        % זיהוי שיא בודד (הקו החזק ביותר)
lines = houghlines(E, theta, rho, peaks);

% הצגת הקו וזוויתו
figure, imshow(I), hold on;
xy = [lines(1).point1; lines(1).point2];
plot(xy(:,1), xy(:,2), 'r', 'LineWidth', 2);
angle_deg = lines(1).theta;
title(['זווית השיפוע: ', num2str(angle_deg), '°']);
I = imread('jeep2.jpg');
G = rgb2gray(I);                 % המרה לגווני אפור
E = edge(G, 'canny');            % זיהוי קצוות

[H, theta, rho] = hough(E);      % התמרת Hough
peaks = houghpeaks(H, 1);        % זיהוי שיא בודד (הקו החזק ביותר)
lines = houghlines(E, theta, rho, peaks);

% הצגת הקו וזוויתו
figure, imshow(I), hold on;
xy = [lines(1).point1; lines(1).point2];
plot(xy(:,1), xy(:,2), 'r', 'LineWidth', 2);
angle_deg = lines(1).theta;
title(['זווית השיפוע: ', num2str(angle_deg), '°']);

% נבחר ידנית את מרכזי הגלגלים או נשתמש ב־imfindcircles
x1 = 230; y1 = 380;  % גלגל קדמי (דוגמה)
x2 = 340; y2 = 260;  % גלגל אחורי (דוגמה)

dx = x2 - x1;
dy = y2 - y1;
angle_rad = atan2(dy, dx);
angle_deg = rad2deg(angle_rad);

% הצגת התוצאה על התמונה
figure, imshow(I), hold on;
plot([x1 x2], [y1 y2], 'b', 'LineWidth', 2);
title(['זווית בין הגלגלים: ', num2str(angle_deg), '°']);


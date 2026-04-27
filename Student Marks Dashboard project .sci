// ============================================
// STUDENT MARKS DASHBOARD (FINAL FIXED)
// ============================================

clc; close; clf;

// DATA
marks = [72,85,90,55,63,78,92,48,67,74,...
         88,59,95,71,83,46,77,69,91,82,...
         53,76,64,87,70,58,93,61,79,66];

n = length(marks);

// STATS
avg = mean(marks);
med = median(marks);
sd  = stdev(marks);

// OUTPUT
disp("===== REPORT =====");
printf("Average: %.2f\n", avg);

// GRADES
O=0;A=0;B=0;C=0;D=0;F=0;

for i=1:n
    m = marks(i);
    if m>=90 then O=O+1;
    elseif m>=75 then A=A+1;
    elseif m>=60 then B=B+1;
    elseif m>=50 then C=C+1;
    elseif m>=40 then D=D+1;
    else F=F+1;
    end
end

// ===== CREATE SINGLE WINDOW =====
scf(0);
clf();

// -------- GRAPH 1 --------
subplot(3,3,1);
bar(marks);
xtitle("Bar Chart","Student","Marks");
xgrid();

// -------- GRAPH 2 --------
subplot(3,3,2);
histplot(10,marks);
xtitle("Histogram","Marks","Count");

// -------- GRAPH 3 (PIE FIX) --------
subplot(3,3,3);
theta = cumsum([O A B C D F])/sum([O A B C D F])*2*%pi;
x = cos(theta); y = sin(theta);
plot(x,y);
xtitle("Pie (Approx)");

// -------- GRAPH 4 --------
subplot(3,3,4);
sorted = gsort(marks,'g','i');
plot(sorted,'b-o');
xtitle("Sorted","Rank","Marks");

// -------- GRAPH 5 --------
subplot(3,3,5);
plot(1:n,marks,'r*');
xtitle("Scatter","Student","Marks");

// -------- GRAPH 6 --------
subplot(3,3,6);
plot(cumsum(marks));
xtitle("Cumulative Marks");

// -------- GRAPH 7 (3D) --------
subplot(3,3,7);
[X,Y] = meshgrid(1:10,1:10);
Z = sin(X)+cos(Y);
surf(X,Y,Z);
xtitle("3D Surface");

// -------- GRAPH 8 --------
subplot(3,3,8);
plot(abs(fft(marks)));
xtitle("FFT");

// -------- GRAPH 9 --------
subplot(3,3,9);
plot(marks,'g','thickness',2);
xtitle("Trend");

// FORCE DRAW
drawnow();

disp("All 9 graphs displayed successfully!");

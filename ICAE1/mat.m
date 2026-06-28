// (a) Read the image and display as original_Image


original_Image = imread('cancerCell.png');
imshow(original_Image);
title('Original Image');

// (b) Convert image to grayscale → gray_Image


gray_Image = rgb2gray(original_Image);
imshow(gray_Image);
title('Grayscale Image');


// (c) Display original & grayscale together

figure;
subplot(1,2,1);
imshow(original_Image);
title('Original Image');

subplot(1,2,2);
imshow(gray_Image);
title('Grayscale Image');


// (d) Reduce resolution by half

half_Image = imresize(gray_Image, 0.5);
imshow(half_Image);
title('Half Resolution Image');


// (e) Display histogram of grayscale image


figure;
imhist(gray_Image);
title('Histogram of Grayscale Image');


// (f) Histogram Equalization

eq_Image = histeq(gray_Image);

figure;
imshow(eq_Image);
title('Equalized Image');

figure;
imhist(eq_Image);
title('Histogram After Equalization');



// (g) Histogram Sliding (Brightness change)
// (I) Brighten image by adding 0.2

gray_double = im2double(gray_Image);
bright_Image = gray_double + 0.2;

imshow(bright_Image);
title('Brightened Image');

// (II) Show original image & histogram together

figure;
subplot(1,2,1);
imshow(gray_Image);
title('Original Grayscale');

subplot(1,2,2);
imhist(gray_Image);
title('Original Histogram');


//(III) Show modified image & histogram

figure;
subplot(1,2,1);
imshow(bright_Image);
title('Brightened Image');

subplot(1,2,2);
imhist(bright_Image);
title('Brightened Histogram');


// (h) Simple Thresholding (Use threshold = 80)

binary_Image = gray_Image > 80;

figure;
subplot(1,2,1);
imshow(gray_Image);
title('Original Image');

subplot(1,2,2);
imshow(binary_Image);
title('Segmented Image');


// (i) Multilevel Thresholding

T = multithresh(gray_Image,1);
seg_Image = gray_Image > T;

figure;
subplot(1,2,1);
imshow(gray_Image);
title('Original Image');

subplot(1,2,2);
imshow(seg_Image);
title('Segmented Image using Multithresh');









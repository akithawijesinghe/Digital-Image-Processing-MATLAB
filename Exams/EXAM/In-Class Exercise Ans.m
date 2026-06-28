% In-Class Exercise

% display it as original_Image.
original_image = imread("cancer.jpg");
figure;
imshow(original_image);
title('Original image');

% Display the images original_Image and gray_Image together
gray_image = rgb2gray(original_image);

figure;
subplot(1,2,1);
imshow(original_image);
title('Original image');

subplot(1,2,2);
imshow(gray_image);
title('gray image');
%% 
% Reduce the resolution of image gray_Image by half.

resize_image = imresize(gray_image, 0.5);
imshow(resize_image);
title('resolution half Image')
%% 
% Display the histogram
imhist(gray_image);
title('histogram of image gray Image')
%% 
% Equalize and display the histogram.
equalize_image = histeq(gray_image);
imhist(equalize_image);
title('Equalize Image');

%% 
% Brighten the gray_Image by adding 0.2 to its pixel values.

double_image = im2double(gray_image);
bright_image = double_image + 0.2;
%% 
% Show the original image and its histogram together 
subplot(1,2,1);
imshow(gray_image);
title('Original Image');
subplot(1,2,2);
imhist(gray_image);
title('Original Image Histogram')
%% 
% Show the modified image and its histogram
subplot(1,2,1)
imshow(bright_image);
title('Modified Image')
subplot(1,2,2)
imhist(bright_image);
title('Modified Image Histogram')
%% 
% display the original and segmented images
segmented_image = gray_image > 80;

subplot(1,2,1);
imshow(gray_image);
title('Original Image');

subplot(1,2,2);
imshow(segmented_image);
title('Segmented Image');
%% 
%Multilevel image thresholds
 
% Calculate a single threshold value using multithresh. 

level = 1;

threshold = multithresh(gray_image, level);

% Segment the image into two regions using that threshold value. 

segmented_image = imquantize(gray_image, threshold);
segmented_image_display = mat2gray(segmented_image);

% Display the original and segmented images
subplot(1,2,1);
imshow(gray_image);
title('Original Image');

subplot(1,2,2);
imshow(segmented_image_display);
title('Segmented Image')
%% 
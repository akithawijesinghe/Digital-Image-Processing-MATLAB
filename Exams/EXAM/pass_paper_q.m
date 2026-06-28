original_image = imread("cancer.jpeg");
gray_image = rgb2gray(original_image);

subplot(1,2,1)
imshow(original_image);
title("Original image")

subplot(1,2,2)
imshow(gray_image);
title("gray image")
%% 

resize_image = imresize(gray_image, 0.5);
imshow(resize_image)
%% 

imhist(gray_image)
%% 

equalize_image = histeq(gray_image);
imshow(equalize_image)
%% 

double_image = im2double(gray_image);
bright_image = double_image + 0.2;

subplot(1,2,1)
imshow(gray_image);
subplot(1,2,2)
imhist(gray_image);

%% 

subplot(1,2,1)
imshow(bright_image);
subplot(1,2,2)
imhist(bright_image);
%% 

segmented_image = gray_image > 80;

subplot(1,2,1)
imshow(gray_image);
subplot(1,2,2)
imshow(segmented_image);
%% 

level = 1;

threshold = multithresh(gray_image, level);

segmented_image = imquantize(gray_image, threshold);
segmented_image_display = mat2gray(segmented_image);

subplot(1,2,1)
imshow(gray_image);
subplot(1,2,2)
imshow(segmented_image_display);

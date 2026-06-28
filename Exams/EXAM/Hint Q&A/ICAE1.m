Original_img = imread('fru.jpg');
imshow(Original_img);
title('Original Image');
%% 
gray_img = rgb2gray(Original_img);
imshow(gray_img);
title('Gray Image');
%% 
half_img = imresize(gray_img , 0.5);
imshow(half_img);
title('Half Image');
%% 
imhist(gray_img);
title('Histo Gray Img');
%% 
equalized_image = histeq(gray_img);
imshow(equalized_image);
title('equalized image');
%% 
figure;
subplot(1,2,1);
imshow(equalized_image);
title('equalized image');

subplot(1,2,2);
imhist(equalized_image);
title('equalized image Histo');
%% 
image_doble = im2double(gray_img);
dark_image = image_doble - 0.15;
imshow(dark_image);
title('Darken Image');
%% 
binary_image = gray_img > 80;

figure;
subplot(1,2,1);
imshow(gray_img);
title('Original Gray Image');


subplot(1,2,2);
imshow(binary_image);
title('Binary Image');
%% 
level = 2;
threshold = multithresh(gray_img , level);

segmented_img = imquantize(gray_img , threshold);

figure;
subplot(1,2,1);
imshow(gray_img);
title('Original Image');


subplot(1,2,2);
imshow(segmented_img , []);
title('segmented img using MulatiThresh');
%% 



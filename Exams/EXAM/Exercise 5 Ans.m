I = imread('melanoma.jpg');
imshow(I)
%% 

gray_image = rgb2gray(I);
imshow(gray_image)
%% 

ave_filter = fspecial("average", [3,3]);
ave_img = imfilter(gray_image, ave_filter);

med_img = medfilt2(gray_image, [9,9]);

subplot(1,3,1)
imshow(gray_image)
subplot(1,3,2)
imshow(ave_img)
subplot(1,3,3)
imshow(med_img)
%% 

noise_image = imnoise(gray_image, 'salt & pepper');
imshow(noise_image)
%% 

segmented_img = gray_image > 130;

subplot(1,2,1)
imshow(gray_image)
subplot(1,2,2)
imshow(segmented_img)
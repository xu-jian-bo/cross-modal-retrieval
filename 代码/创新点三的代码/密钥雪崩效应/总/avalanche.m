% 原始图像
img = imread('test.jpg');

% 密钥
key0 = [1 2 3 4];
img_1 = double(img(:,:,1));
e_1 = encryption(img_1,key0);
img_2 = double(img(:,:,2));
e_2 = encryption(img_2,key0);
img_3 = double(img(:,:,3));
e_3 = encryption(img_3,key0);

% 微变密钥
key1 = [1 2 3 4.00001];
img_1 = double(img(:,:,1));
e_11 = encryption(img_1,key1);
img_2 = double(img(:,:,2));
e_22 = encryption(img_2,key1);
img_3 = double(img(:,:,3));
e_33 = encryption(img_3,key1);

% 原始图像
image = cat(3,img_1,img_2,img_3);%合并
imshow(uint8(image),'Border','tight');

% 密文图像
e = cat(3,e_1,e_2,e_3);
imshow(uint8(e),'Border','tight');

% 微变密钥后的密文图像
ee = cat(3,e_11,e_22,e_33);
imshow(uint8(ee),'Border','tight');

% 密钥雪崩效应
imshow(uint8(abs(ee-e)),'Border','tight');
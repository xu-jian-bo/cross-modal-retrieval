clear;clc;

% 原图
img = imread('test.jpg');
img_1 = double(img(:,:,1));
key0 = [1 2 3 4];
e_1 = encryption(img_1,key0);
img_2 = double(img(:,:,2));
e_2 = encryption(img_2,key0);
img_3 = double(img(:,:,3));
e_3 = encryption(img_3,key0);
image = cat(3,img_1,img_2,img_3);%合并
imshow(uint8(image),'Border','tight');

% 密文图像
e = cat(3,e_1,e_2,e_3);
imshow(uint8(e),'Border','tight');

% 正确解密图
key1 = [1 2 3 4];
d_1 = decryption(e_1,key1);
d_2 = decryption(e_2,key1);
d_3 = decryption(e_3,key1);
d = cat(3,d_1,d_2,d_3);
imshow(uint8(d),'Border','tight');

% 错误解密图
key2 = [1 2 3 4.00001];
d1_1 = decryption(e_1,key2);
d1_2 = decryption(e_2,key2);
d1_3 = decryption(e_3,key2);
d1 = cat(3,d1_1,d1_2,d1_3);
imshow(uint8(d1),'Border','tight');
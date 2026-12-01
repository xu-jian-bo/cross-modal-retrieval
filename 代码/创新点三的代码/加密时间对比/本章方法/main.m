clear;clc;

% 原图
img = imread('test.jpg');
img_1 = double(img(:,:,1));
%key0 = input('请输入加密密钥：');
tic;
key0 = [1 2 3 4];
e_1 = encryption(img_1,key0);
img_2 = double(img(:,:,2));
e_2 = encryption(img_2,key0);
img_3 = double(img(:,:,3));
e_3 = encryption(img_3,key0);
image = cat(3,img_1,img_2,img_3);%合并
toc; % 时间已过 5.973630 秒。


% 正确解密图
%key1 = input('请输入正确解密密钥：');
tic;
key1 = [1 2 3 4];
d_1 = decryption(e_1,key1);
d_2 = decryption(e_2,key1);
d_3 = decryption(e_3,key1);
d = cat(3,d_1,d_2,d_3);
toc; % 时间已过 6.025760 秒。
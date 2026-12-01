clear;clc;

% 原图
img = imread('test.jpg');
img_1 = double(img(:,:,1));
%key0 = input('请输入加密密钥：');
tic;
key0 = [1 2 3 4];
e_1 = chenjiami(img_1,key0);
img_2 = double(img(:,:,2));
e_2 = chenjiami(img_2,key0);
img_3 = double(img(:,:,3));
e_3 = chenjiami(img_3,key0);
image = cat(3,img_1,img_2,img_3);%合并
toc; % 时间已过 5.925653 秒。


% 正确解密图
%key1 = input('请输入正确解密密钥：');
tic;
key1 = [1 2 3 4];
d_1 = chenjiemi(e_1,key1);
d_2 = chenjiemi(e_2,key1);
d_3 = chenjiemi(e_3,key1);
d = cat(3,d_1,d_2,d_3);
toc; % 时间已过 5.994839 秒。
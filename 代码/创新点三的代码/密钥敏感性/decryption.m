function I = decryption(image,data)
y0 = data(1:4); % 初值
[M, M] = size(image); % 图像长和宽（这里长和宽相等，都为M）
x0 = 0; % 起始时间点
xf = 200; % 终止时间点
[t, ym] = ode45('Chen',x0:0.001:xf,y0); % ym为生成的伪随机序列


% 计数
Q = 256/8; % 像素值划分
count1 = 0;
count2 = 0;
count3 = 0;
count4 = 0;
count5 = 0;
count6 = 0;
count7 = 0;
count8 = 0;
for j = 1:M
    for i = 1:M
        if (image(i,j) < Q)
            count1 = count1 + 1;
        elseif (image(i,j) < 2*Q)
            count2 = count2 + 1;
        elseif (image(i,j) < 3*Q)
            count3 = count3 + 1;
        elseif (image(i,j) < 4*Q)
            count4 = count4 + 1;
        elseif (image(i,j) < 5*Q)
            count5 = count5 + 1;
        elseif (image(i,j) < 6*Q)
            count6 = count6 + 1;
        elseif (image(i,j) < 7*Q)
            count7 = count7 + 1;
        elseif (image(i,j) < 8*Q)
            count8 = count8 + 1;
        end
    end
end

% 生成对应的超混沌伪随机序列(一)
if (count1 ~= 0)
    for i = 1:4
        ymm1(:,i) = round(mod((abs(ym(100:count1+99,i))-floor(abs(ym(100:count1+99,i))))*10^14, Q));
    end
    y_sum1 = ymm1(:,1) + ymm1(:,2) + ymm1(:,3) + ymm1(:,4);
    yp1 = mod(y_sum1, Q);
end
% 生成对应的超混沌伪随机序列(二)
if (count2 ~= 0)
    for i = 1:4
        ymm2(:,i) = round(mod((abs(ym(100:count2+99,i))-floor(abs(ym(100:count2+99,i))))*10^14, Q));
    end
    y_sum2 = ymm2(:,1) + ymm2(:,2) + ymm2(:,3) + ymm2(:,4);
    yp2 = mod(y_sum2, Q);
end
% 生成对应的超混沌伪随机序列(三)
if (count3 ~= 0)
    for i = 1:4
        ymm3(:,i) = round(mod((abs(ym(100:count3+99,i))-floor(abs(ym(100:count3+99,i))))*10^14, Q));
    end
    y_sum3 = ymm3(:,1) + ymm3(:,2) + ymm3(:,3) + ymm3(:,4);
    yp3 = mod(y_sum3, Q);
end
% 生成对应的超混沌伪随机序列(四)
if (count4 ~= 0)
    for i = 1:4
        ymm4(:,i) = round(mod((abs(ym(100:count4+99,i))-floor(abs(ym(100:count4+99,i))))*10^14, Q));
    end
    y_sum4 = ymm4(:,1) + ymm4(:,2) + ymm4(:,3) + ymm4(:,4);
    yp4 = mod(y_sum4, Q);
end
% 生成对应的超混沌伪随机序列(五)
if (count5 ~= 0)
    for i = 1:4
        ymm5(:,i) = round(mod((abs(ym(100:count5+99,i))-floor(abs(ym(100:count5+99,i))))*10^14, Q));
    end
    y_sum5 = ymm5(:,1) + ymm5(:,2) + ymm5(:,3) + ymm5(:,4);
    yp5 = mod(y_sum5, Q);
end
% 生成对应的超混沌伪随机序列(六)
if (count6 ~= 0)
    for i = 1:4
        ymm6(:,i) = round(mod((abs(ym(100:count6+99,i))-floor(abs(ym(100:count6+99,i))))*10^14, Q));
    end
    y_sum6 = ymm6(:,1) + ymm6(:,2) + ymm6(:,3) + ymm6(:,4);
    yp6 = mod(y_sum6, Q);
end
% 生成对应的超混沌伪随机序列(七)
if (count7 ~= 0)
    for i = 1:4
        ymm7(:,i) = round(mod((abs(ym(100:count7+99,i))-floor(abs(ym(100:count7+99,i))))*10^14, Q));
    end
    y_sum7 = ymm7(:,1) + ymm7(:,2) + ymm7(:,3) + ymm7(:,4);
    yp7 = mod(y_sum7, Q);
end
% 生成对应的超混沌伪随机序列(八)
if (count8 ~= 0)
    for i = 1:4
        ymm8(:,i) = round(mod((abs(ym(100:count8+99,i))-floor(abs(ym(100:count8+99,i))))*10^14, Q));
    end
    y_sum8 = ymm8(:,1) + ymm8(:,2) + ymm8(:,3) + ymm8(:,4);
    yp8 = mod(y_sum8, Q);
end

% 像素值替换
num1 = 1;
num2 = 1;
num3 = 1;
num4 = 1;
num5 = 1;
num6 = 1;
num7 = 1;
num8 = 1;
for i = 1:M
    for j = 1:M
        if (image(i,j) < Q)
            I(i,j) = bitxor(image(i,j), yp1(num1,1));
            I(i,j) = mod(I(i,j), Q); % 因为图像的像素值在0~Q-1之间
            num1 = num1 + 1;
        elseif (image(i,j) < 2*Q)
            I(i,j) = bitxor(image(i,j), yp2(num2,1));
            I(i,j) = mod(I(i,j), Q) + Q; % 因为图像的像素值在0~2Q-1之间
            num2 = num2 + 1;
        elseif (image(i,j) < 3*Q)
            I(i,j) = bitxor(image(i,j), yp3(num3,1));
            I(i,j) = mod(I(i,j), Q) + 2*Q; % 因为图像的像素值在0~3Q-1之间
            num3 = num3 + 1;
        elseif (image(i,j) < 4*Q)
            I(i,j) = bitxor(image(i,j), yp4(num4,1));
            I(i,j) = mod(I(i,j), Q) + 3*Q; % 因为图像的像素值在0~4Q-1之间
            num4 = num4 + 1;
        elseif (image(i,j) < 5*Q)
            I(i,j) = bitxor(image(i,j), yp5(num5,1));
            I(i,j) = mod(I(i,j), Q) + 4*Q; % 因为图像的像素值在0~5Q-1之间
            num5 = num5 + 1;
        elseif (image(i,j) < 6*Q)
            I(i,j) = bitxor(image(i,j), yp6(num6,1));
            I(i,j) = mod(I(i,j), Q) + 5*Q; % 因为图像的像素值在0~6Q-1之间
            num6 = num6 + 1;
        elseif (image(i,j) < 7*Q)
            I(i,j) = bitxor(image(i,j), yp7(num7,1));
            I(i,j) = mod(I(i,j), Q) + 6*Q; % 因为图像的像素值在0~7Q-1之间
            num7 = num7 + 1;
        elseif (image(i,j) < 8*Q)
            I(i,j) = bitxor(image(i,j), yp8(num8,1));
            I(i,j) = mod(I(i,j), Q) + 7*Q; % 因为图像的像素值在0~8Q-1之间
            num8 = num8 + 1;
        end
    end
end % 最终返回密文图像I


% 利用超混沌伪随机序列ym进行位置置乱
% r,c都是在0~M-1之间的整数
r = round(mod((abs(ym(100:M+99,1))-floor(abs(ym(100:M+99,1))))*10^14, M));
c = round(mod((abs(ym(100:M+99,2))-floor(abs(ym(100:M+99,2))))*10^14, M));
% 列置乱
num0 = 0;
for j = 1:M
    if(c(M-num0,1) == 0) % 列位置坐标不可能为0
        c(M-num0,1) = 10;
    end
    I(:,[1 c(M-num0,1)]) = I(:,[c(M-num0,1) 1]);
    num0 = num0 + 1;
end
% 行置乱
num1 = 0;
for i = 1:M
    if(r(M-num1,1) == 0) % 行位置坐标不可能为0
        r(M-num1,1) = 10;
    end
    I([1 r(M-num1,1)],:) = I([r(M-num1,1) 1],:);
    num1 = num1 + 1;
end % 最终返回图像I
clear;clc;

Path = 'C:\Users\JianBo.X\Desktop\短时傅里叶变换';
File = dir(fullfile(Path,'*.txt'));
K=length(File);
FileNames = {File.name};

for i=1:K
    Name = char(FileNames(i));
    
    fs = 10000;
    A = textread(Name);
    B = A';
    C = B(:,1:1500);
    
    win_sz = 32;
    window = hamming(win_sz); % 选择海明窗
    nfft = 512;
    nooverlap = 2;
    [S, F, T] = spectrogram(C, window, nooverlap, nfft, fs);
    imagesc(T, F, log10(abs(S)));
    
    set(gca, 'YDir', 'normal')
    set(gca,'xtick',[],'xticklabel',[])
    set(gca,'ytick',[],'yticklabel',[])
    set(gca,'looseInset',[0 0 0 0])
    
    saveas(gcf, ['C:\Users\JianBo.X\Desktop\短时傅里叶变换\result\',Name,'.jpg'])
end



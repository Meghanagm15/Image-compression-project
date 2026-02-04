function varargout = JPG_1(varargin)
% JPG_1 MATLAB code for JPG_1.fig
%      JPG_1, by itself, creates a new JPG_1 or raises the existing
%      singleton*.
%
%      H = JPG_1 returns the handle to a new JPG_1 or the handle to
%      the existing singleton*.
%
%      JPG_1('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in JPG_1.M with the given input arguments.
%
%      JPG_1('Property','Value',...) creates a new JPG_1 or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before JPG_1_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to JPG_1_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help JPG_1

% Last Modified by GUIDE v2.5 05-May-2019 22:25:28

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @JPG_1_OpeningFcn, ...
                   'gui_OutputFcn',  @JPG_1_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before JPG_1 is made visible.
function JPG_1_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to JPG_1 (see VARARGIN)

% Choose default command line output for JPG_1
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes JPG_1 wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = JPG_1_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;



function edit1_Callback(hObject, eventdata, handles)
% hObject    handle to edit1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit1 as text
%        str2double(get(hObject,'String')) returns contents of edit1 as a double


% --- Executes during object creation, after setting all properties.
function edit1_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pushbutton1.
function pushbutton1_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global Data  I I1 quality row coln


[fname,pname]=uigetfile('*.jpg','Select the Input Image');
 
Data = imresize( imread(strcat(pname,fname)),[256 256]);   

axes(handles.axes1),imshow(Data)
title 'Input Image'

if ndims(Data)==3
    I=rgb2gray(Data);
else
    I=Data;
end
axes(handles.axes1),imshow(Data)
title 'Input Image in GrayScale'
imwrite(I,'inp_dct_1.jpg')

I1=I;
[row coln]= size(I);
I= double(I);

I = I - (128*ones(256));
quality = input('Image Compression Quality %  : ');


% --- Executes on button press in pushbutton2.
function pushbutton2_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global Data  I I1 quality row coln  Compressed_Data

% Quality Matrix Formulation
%----------------------------------------------------------
Q50 = [ 16 11 10 16 24 40 51 61;
     12 12 14 19 26 58 60 55;
     14 13 16 24 40 57 69 56;
     14 17 22 29 51 87 80 62; 
     18 22 37 56 68 109 103 77;
     24 35 55 64 81 104 113 92;
     49 64 78 87 103 121 120 101;
     72 92 95 98 112 100 103 99];
 
 if quality > 50
     QX = round(Q50.*(ones(8)*((100-quality)/50)));
     QX = uint8(QX);
 elseif quality < 50
     QX = round(Q50.*(ones(8)*(50/quality)));
     QX = uint8(QX);
 elseif quality == 50
     QX = Q50;
 end
 
 
%% DCT / IDCT
DCT_matrix8 = dct(eye(8));
iDCT_matrix8 = DCT_matrix8';   %inv(DCT_matrix8);

dct_restored = zeros(row,coln);
QX = double(QX);
% Encod
for i1=[1:8:row]
    for i2=[1:8:coln]
        zBLOCK=I(i1:i1+7,i2:i2+7);
        win1=DCT_matrix8*zBLOCK*iDCT_matrix8;
        dct_domain(i1:i1+7,i2:i2+7)=win1;
    end
end
% Quant
for i1=[1:8:row]
    for i2=[1:8:coln]
        win1 = dct_domain(i1:i1+7,i2:i2+7);
        win2=round(win1./QX);
        dct_quantized(i1:i1+7,i2:i2+7)=win2;
    end
end
% Decod & DeQuant
for i1=[1:8:row]
    for i2=[1:8:coln]
        win2 = dct_quantized(i1:i1+7,i2:i2+7);
        win3 = win2.*QX;
        dct_dequantized(i1:i1+7,i2:i2+7) = win3;
    end
end
% IDCT
for i1=[1:8:row]
    for i2=[1:8:coln]
        win3 = dct_dequantized(i1:i1+7,i2:i2+7);
        win4=iDCT_matrix8*win3*DCT_matrix8;
        dct_restored(i1:i1+7,i2:i2+7)=win4;
    end
end
I2=dct_restored;
% Image conversion
K=mat2gray(I2);

axes(handles.axes1);imshow(I1);title('Original image');
axes(handles.axes2);imshow(K);title('Restored Image After DCT Compression');
Compressed_Data=K;
% End of image compression
imwrite((Compressed_Data),'comp_img_dct_1.jpg')


% --- Executes on button press in pushbutton3.
function pushbutton3_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

global Data  I I1 quality row coln  Compressed_Data

k=imfinfo('inp_dct_1.jpg'); 
ib=k.Width*k.Height*k.BitDepth/8;
cb=k.FileSize;
%
k1=imfinfo('comp_img_dct_1.jpg'); 
ib1=k1.Width*k1.Height*k1.BitDepth/8;
cb1=k1.FileSize;
%% Compression Ratio Calculation
cr0=round(ib/cb)   % for input image....
cr1=round(ib1/cb1)   % for dwt applied image...
CR=(cr0-cr1)/cr0 
CR1=CR*100
%% PSNR Calculation
D = abs(uint8(I)-uint8(Compressed_Data)).^2;
mse  = sum(D(:))/numel(I)
%% PSNR
psnr = (10*log10(255*255/mse))
set(handles.text3,'string',num2str(psnr));
 set(handles.text5,'string',strcat(num2str(CR1),'%'));


% --- Executes on button press in pushbutton6.
function pushbutton6_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton6 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
MAIN;

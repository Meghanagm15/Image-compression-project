function varargout = JPG_2(varargin)
% JPG_2 MATLAB code for JPG_2.fig
%      JPG_2, by itself, creates a new JPG_2 or raises the existing
%      singleton*.
%
%      H = JPG_2 returns the handle to a new JPG_2 or the handle to
%      the existing singleton*.
%
%      JPG_2('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in JPG_2.M with the given input arguments.
%
%      JPG_2('Property','Value',...) creates a new JPG_2 or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before JPG_2_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to JPG_2_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help JPG_2

% Last Modified by GUIDE v2.5 05-May-2019 22:38:10

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @JPG_2_OpeningFcn, ...
                   'gui_OutputFcn',  @JPG_2_OutputFcn, ...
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


% --- Executes just before JPG_2 is made visible.
function JPG_2_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to JPG_2 (see VARARGIN)

% Choose default command line output for JPG_2
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes JPG_2 wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = JPG_2_OutputFcn(hObject, eventdata, handles) 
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
axes(handles.axes2),imshow(I)
title 'Input Image in GrayScale'
imwrite(I,'inp_dct_2.jpg')

I1=I;


% --- Executes on button press in pushbutton2.
function pushbutton2_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global Data  I I1 quality row coln  Compressed_Data

%% Image Resize
kkk=imresize(I,[256 256]);
I = im2double(kkk);
%% Image Compression using DCT
T = dctcoefficientmatrix(8);
dct = @(block_struct) T * block_struct.data * T';
B = blockproc(I,[8 8],dct);
mask = [1   1   1   1   0   0   0   0
        1   1   1   0   0   0   0   0
        1   1   0   0   0   0   0   0
        1   0   0   0   0   0   0   0
        0   0   0   0   0   0   0   0
        0   0   0   0   0   0   0   0
        0   0   0   0   0   0   0   0
        0   0   0   0   0   0   0   0];
B2 = blockproc(B,[8 8],@(block_struct) mask .* block_struct.data);
invdct = @(block_struct) T' * block_struct.data * T;
I2 = blockproc(B2,[8 8],invdct);
% figure,imshow(kkk)
% title('Input Image');
% imwrite(kkk,'org_iii.jpg','jpg') %% input image in grayscale form




axes(handles.axes1);imshow(I1);title('Original image');
axes(handles.axes2);imshow(I2);title('Compressed Image using DCT ');
Compressed_Data=I2;
% End of image compression
imwrite((Compressed_Data),'comp_img_dct_2.jpg')


% --- Executes on button press in pushbutton3.
function pushbutton3_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

global Data  I I1 quality row coln  Compressed_Data

k=imfinfo('inp_dct_2.jpg'); 
ib=k.Width*k.Height*k.BitDepth/8;
cb=k.FileSize;
%
k1=imfinfo('comp_img_dct_2.jpg'); 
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

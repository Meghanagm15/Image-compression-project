function varargout = WDR_1(varargin)
% WDR_1 MATLAB code for WDR_1.fig
%      WDR_1, by itself, creates a new WDR_1 or raises the existing
%      singleton*.
%
%      H = WDR_1 returns the handle to a new WDR_1 or the handle to
%      the existing singleton*.
%
%      WDR_1('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in WDR_1.M with the given input arguments.
%
%      WDR_1('Property','Value',...) creates a new WDR_1 or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before WDR_1_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to WDR_1_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help WDR_1

% Last Modified by GUIDE v2.5 05-May-2019 15:59:10

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @WDR_1_OpeningFcn, ...
                   'gui_OutputFcn',  @WDR_1_OutputFcn, ...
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


% --- Executes just before WDR_1 is made visible.
function WDR_1_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to WDR_1 (see VARARGIN)

% Choose default command line output for WDR_1
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes WDR_1 wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = WDR_1_OutputFcn(hObject, eventdata, handles) 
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
global Data  Data_gray Data_grayD  X Xc


[fname,pname]=uigetfile('*.jpg','Select the Input Image');
 
Data = imresize( imread(strcat(pname,fname)),[256 256]);   
axes(handles.axes1),imshow(Data)
title 'Input Image'
imwrite(Data,'inp_wdr.jpg')


% --- Executes on button press in pushbutton2.
function pushbutton2_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global Data  Data_gray Data_grayD  X  Xc cr bpp
Data_gray = rgb2gray(Data);      
Data_grayD = im2double(Data_gray);    
axes(handles.axes2), 
set(gcf,'numbertitle','off','name','Grayscale Image'), 
imshow(Data_grayD)       
title 'Input Image in GrayScale'

Data_mean = mean(Data_grayD);     
[a b] = size(Data_gray);
%% 

X = Data;

[cr,bpp] = wcompress('c',X,'wcomp_dct_iii.wtc','wdr','maxloop',13)
% cr-compression ratio && bpps-bit per pixel
Xc = wcompress('u','wcomp_dct_iii.wtc');
imwrite(Xc,'comp_img_wdr.jpg','jpg')


axes(handles.axes2),imshow(Xc)
title 'WDR-Compressed Image'


axes(handles.axes1),imshow(Data)
title 'Input Image'

% --- Executes on button press in pushbutton3.
function pushbutton3_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

global Data  Data_gray Data_grayD  X Xc cr bpp

size(Xc)
size(Data)

Compressed_Data=Xc;

%% PSNR Calculation
D = abs(uint8(Data)-uint8(Compressed_Data)).^2;
mse  = sum(D(:))/numel(Data_gray)
%% PSNR
psnr = (10*log10(255*255/mse))
set(handles.text3,'string',num2str(psnr));
 set(handles.text5,'string',strcat(num2str(cr),'%'));
 cr
bpp


% --- Executes on button press in pushbutton6.
function pushbutton6_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton6 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
MAIN;

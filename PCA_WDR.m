function varargout = PCA_WDR(varargin)
% PCA_WDR MATLAB code for PCA_WDR.fig
%      PCA_WDR, by itself, creates a new PCA_WDR or raises the existing
%      singleton*.
%
%      H = PCA_WDR returns the handle to a new PCA_WDR or the handle to
%      the existing singleton*.
%
%      PCA_WDR('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in PCA_WDR.M with the given input arguments.
%
%      PCA_WDR('Property','Value',...) creates a new PCA_WDR or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before PCA_WDR_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to PCA_WDR_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help PCA_WDR

% Last Modified by GUIDE v2.5 05-May-2019 15:59:53

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @PCA_WDR_OpeningFcn, ...
                   'gui_OutputFcn',  @PCA_WDR_OutputFcn, ...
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


% --- Executes just before PCA_WDR is made visible.
function PCA_WDR_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to PCA_WDR (see VARARGIN)

% Choose default command line output for PCA_WDR
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes PCA_WDR wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = PCA_WDR_OutputFcn(hObject, eventdata, handles) 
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
global Data  Data_gray Data_grayD OriginalData_trans OriginalData Compressed_Data
global X Xc cr bpp psnr


[fname,pname]=uigetfile('*.jpg','Select the Input Image');
 
Data = imresize( imread(strcat(pname,fname)),[256 256]);   
imwrite(Data,'inp_pca.jpg')

axes(handles.axes1),imshow(Data)
title 'Input Image'


% --- Executes on button press in pushbutton2.
function pushbutton2_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global Data  Data_gray Data_grayD OriginalData_trans OriginalData Compressed_Data
global X Xc cr bpp psnr
if ndims(Data)==3
Data_gray = rgb2gray(Data); 
else
    Data_gray=Data;
end
Data_grayD = im2double(Data_gray);    
axes(handles.axes2), 
set(gcf,'numbertitle','off','name','Grayscale Image'), 
imshow(Data_grayD)       
title 'Input Image in GrayScale'
Data_mean = mean(Data_grayD);     
[a b] = size(Data_gray);
Data_meanNew = repmat(Data_mean,a,1);
DataAdjust = Data_grayD - Data_meanNew;
cov_data = cov(DataAdjust);  
[V, D] = eig(cov_data);
V_trans = transpose(V);
DataAdjust_trans = transpose(DataAdjust); 
FinalData = V_trans * DataAdjust_trans;  
% End of PCA code

% Start of Inverse PCA code,
OriginalData_trans = inv(V_trans) * FinalData;                        
OriginalData = transpose(OriginalData_trans) + Data_meanNew;          
axes(handles.axes1),
set(gcf,'numbertitle','off','name','RecoveredImage'),
imshow(OriginalData)    
title 'Trasnposed Image'



% PCs=input('Enter number of PC colomuns needed?   : ');  
PCs= 200;
PCs = b - PCs;                                                        
Reduced_V = V;                                                        

for i = 1:PCs,                                                        
  Reduced_V(:,1) =[];
end

Y=Reduced_V'* DataAdjust_trans;                                       
Compressed_Data=Reduced_V*Y;                                          
Compressed_Data = Compressed_Data' + Data_meanNew;  

axes(handles.axes2),                                                               
set(gcf,'numbertitle','off','name','Compressed Image'), 
imshow(Compressed_Data)
title 'PCA-Compressed Image'
% End of image compression
imwrite((Compressed_Data),'comp_img_pca.jpg')

%% 
axes(handles.axes1),imshow(Data)
title 'Input Image'

% --- Executes on button press in pushbutton3.
function pushbutton3_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global Data  Data_gray Data_grayD OriginalData_trans OriginalData Compressed_Data
global X Xc cr bpp psnr
[fname,pname]=uigetfile('comp_img_pca.jpg','Select the Input Image');

X = imread(strcat(pname,fname));
X=imresize(X,[256 256]);
imwrite(X,'inp_pca_wdr.jpg')

[cr,bpp] = wcompress('c',X,'wcomp_pca_wdr.wtc','wdr','maxloop',13)
% cr-compression ratio && bpps-bit per pixel
Xc = wcompress('u','wcomp_pca_wdr.wtc');
imwrite(uint8(Xc),'comp_img_pca_wdr.jpg','jpg')
%%


axes(handles.axes1);imshow(Data_gray)
title 'Input Image'

axes(handles.axes2);imshow(uint8(Xc))
title 'WDR Compressed Image (After PCA)'

%% PSNR Calculation
D = abs(uint8(Data_gray)-uint8(Xc)).^2;
mse  = sum(D(:))/numel(Data_gray)
%% PSNR
psnr = (10*log10((255*255)/mse))
set(handles.text3,'string',num2str(psnr));
 set(handles.text5,'string',strcat(num2str(cr),'%'));


% --- Executes on button press in pushbutton6.
function pushbutton6_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton6 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
MAIN;

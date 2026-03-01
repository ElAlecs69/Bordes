clc; 
clear; 
close all;

% Cargar imagen
imagen = imread('postips.png'); % Usa la imagen cargada
imagen_gray = rgb2gray(imagen); % Convertir a escala de grises

% Aplicar filtro Gaussiano para reducir ruido
imagen_filtro = imgaussfilt(imagen_gray, 1.5);

% Detección de bordes con operadores clásicos
bordes_sobel = edge(imagen_filtro, 'sobel'); 
bordes_prewitt = edge(imagen_filtro, 'prewitt'); 
bordes_canny = edge(imagen_filtro, 'canny', [0.05, 0.2]); % Ajuste de umbrales
bordes_laplacian = edge(imagen_filtro, 'log', 0.002); % Laplaciano con umbral

% Operaciones morfológicas para mejorar bordes
se = strel('disk', 1); % Elemento estructurante
bordes_canny = imdilate(bordes_canny, se); % Expandir bordes
bordes_sobel = imdilate(bordes_sobel, se);
bordes_prewitt = imdilate(bordes_prewitt, se);
bordes_laplacian = imdilate(bordes_laplacian, se);

% Detectar fronteras en imagen binaria
imagen_binaria = imbinarize(imagen_filtro); 
bordes_bin = edge(imagen_binaria, 'canny'); 

% Mostrar los bordes detectados
figure;
subplot(2,3,1), imshow(imagen_gray), title('Imagen en Escala de Grises');
subplot(2,3,2), imshow(bordes_sobel), title('Bordes - Sobel');
subplot(2,3,3), imshow(bordes_prewitt), title('Bordes - Prewitt');
subplot(2,3,4), imshow(bordes_canny), title('Bordes - Canny');
subplot(2,3,5), imshow(bordes_laplacian), title('Bordes - Laplaciano');
subplot(2,3,6), imshow(bordes_bin), title('Fronteras de Objetos');

disp('Detección de bordes mejorada completada.');

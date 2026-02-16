using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.Logging;
using Newtonsoft.Json;
using Queries.Data;
using Queries.Inferface;
using Queries.Services.Helpers;
using System;
using System.Collections.Generic;
using System.IO;
using System.Net.Http;
using System.Threading.Tasks;

namespace Queries.Services
{
    public class ConnecteurService : IConnecteurService
    {
        public string _urlService;
        private readonly IConfiguration _configuration;
        private readonly ILogger<ConnecteurService> _logger;
        public ConnecteurService(IConfiguration configuration ,ILogger<ConnecteurService> logger)
        {
            _configuration = configuration;
            _urlService = EnvirementVarriableHelper.GetMinioURL(_configuration);
            _logger = logger;
        }
        private string GenerateFileUrl(string filePath)
        {
            string baseLocalPath = @"C:\LOCAL\3dd5cfe1-025d-4d66-8833-c88601c8a99e\";
            string baseUrl = "https://example.com/uploads/"; // URL de base à adapter

            if (filePath.StartsWith(baseLocalPath))
            {
                string relativePath = filePath.Replace(baseLocalPath, "").Replace("\\", "/"); // Convertir en chemin web
                return $"{baseUrl}{relativePath}";
            }

            return filePath; // Retourne le chemin local si aucune correspondance
        }

        public async Task<bool> UploadFile(FileUploadRequest request)
        {
            if (request == null || request.File == null || request.File.Length == 0)
            {
                _logger.LogWarning("Invalid file upload request.");
                return false;
            }

            try
            {
                // Vérifier et créer le dossier s'il n'existe pas
                if (!Directory.Exists(request.Path))
                {
                    Directory.CreateDirectory(request.Path);
                }

                string fullPath = Path.Combine(request.Path, request.NewName);

                using (var stream = new FileStream(fullPath, FileMode.Create))
                {
                    await request.File.CopyToAsync(stream);
                }

                _logger.LogInformation($"File uploaded successfully to {fullPath}");
                return true;
            }
            catch (Exception ex)
            {
                _logger.LogError($"File upload failed: {ex.Message}");
                return false;
            }
        }


        public Task<string> GetUrlFile(string relativePath)
        {
            if (string.IsNullOrEmpty(relativePath))
                return Task.FromResult(string.Empty);

            // Base URL depuis appsettings.json, ex: http://192.168.1.188:42900/files
            string baseUrl = _configuration["StaticFilesBaseUrl"]?.TrimEnd('/');

            if (string.IsNullOrEmpty(baseUrl))
                return Task.FromResult(string.Empty);

            // Nettoyer le chemin
            string cleanPath = relativePath.Replace("\\", "/");

            // Récupère le domaine dynamique (ex: LOCAL, DEV, etc.)
            const string prefixToRemove = "LOCAL/";

            if (cleanPath.StartsWith(prefixToRemove, StringComparison.OrdinalIgnoreCase))
            {
                cleanPath = cleanPath.Substring(prefixToRemove.Length);
            }


            
            // Construction de l’URL finale
            string fullUrl = $"{baseUrl}/{cleanPath}";

            return Task.FromResult(fullUrl);
        }





        public async Task<List<ListObjects>> GetListlFile(string path)
        {
            List<ListObjects> filesList = new List<ListObjects>();

            try
            {
                // Vérifier si le répertoire existe
                if (!Directory.Exists(path))
                {
                    _logger.LogWarning($"Le chemin spécifié '{path}' n'existe pas.");
                    return filesList;
                }

                // Récupérer tous les fichiers du dossier et de ses sous-répertoires
                string[] files = Directory.GetFiles(path, "*.png", SearchOption.AllDirectories);

                foreach (var file in files)
                {
                    FileInfo fileInfo = new FileInfo(file);
                    filesList.Add(new ListObjects
                    {
                        Id = Guid.NewGuid(),
                        FileName = fileInfo.Name,
                        FilePath = fileInfo.FullName,
                        Url = GenerateFileUrl(fileInfo.FullName)
                    });
                }

                _logger.LogInformation($"Récupération de {filesList.Count} fichiers depuis '{path}' réussie.");
            }
            catch (Exception ex)
            {
                _logger.LogError($"Erreur lors de la récupération des fichiers du chemin '{path}': {ex.Message}");
            }

            return await Task.FromResult(filesList);
        }



        public async Task<bool> RemoveFile(string path)
        {
            try
            {
                if (string.IsNullOrEmpty(path))
                {
                    _logger.LogWarning("Le chemin du fichier est vide ou null.");
                    return false;
                }

                if (File.Exists(path))
                {
                    File.Delete(path);
                    _logger.LogInformation($"Fichier supprimé avec succès : {path}");
                    return true;
                }
                else
                {
                    _logger.LogWarning($"Fichier introuvable : {path}");
                    return false;
                }
            }
            catch (Exception ex)
            {
                _logger.LogError($"Erreur lors de la suppression du fichier : {ex.Message}");
                return false;
            }
        }
    }
}

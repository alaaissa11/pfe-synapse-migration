# =========================
# Étape 1 : Build
# =========================
FROM mcr.microsoft.com/dotnet/sdk:5.0 AS build
WORKDIR /src

# Copier tous les fichiers csproj nécessaires avant restore
COPY ["API/API.csproj", "API/"]
COPY ["Application.Services.Module/Application.Services.Module.csproj", "Application.Services.Module/"]
COPY ["Infrastructure.Persistence/Infrastructure.Persistence.csproj", "Infrastructure.Persistence/"]
COPY ["Queries.Services/Queries.Services.csproj", "Queries.Services/"]
COPY ["Application.Services/Application.Services.csproj", "Application.Services/"]
COPY ["Domain/Domain.csproj", "Domain/"]
COPY ["Queries.Data/Queries.Data.csproj", "Queries.Data/"]
COPY ["Queries.Inferface/Queries.Inferface.csproj", "Queries.Inferface/"]

# Restaurer les dépendances
RUN dotnet restore "API/API.csproj"

# Copier tout le reste du code
COPY . .

# Publier l'application
WORKDIR "/src/API"
RUN dotnet publish "API.csproj" -c Release -o /out

# =========================
# Étape 2 : Runtime
# =========================
FROM mcr.microsoft.com/dotnet/aspnet:5.0 AS final
WORKDIR /app

# Variables d'environnement
ENV ASPNETCORE_URLS=http://+:80 \
    DOTNET_RUNNING_IN_CONTAINER=true \
    STORAGE_ROOT=/data/files \
    PUBLIC_BASE_URL=http://localhost:42900

# Exposer le port HTTP
EXPOSE 80

# Monter volume pour fichiers utilisateurs
VOLUME ["/data/files"]

# Copier l'application publiée depuis l'étape build
COPY --from=build /out .

# Point d'entrée
ENTRYPOINT ["dotnet", "API.dll"]

FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build
WORKDIR /src
COPY ./src/EndlessQuests.Api/EndlessQuests.Api.csproj ./src/EndlessQuests.Api/
RUN dotnet restore ./src/EndlessQuests.Api/EndlessQuests.Api.csproj
COPY . .
RUN dotnet publish ./src/EndlessQuests.Api/EndlessQuests.Api.csproj -c Release -o /app/publish

FROM mcr.microsoft.com/dotnet/aspnet:9.0 AS final
WORKDIR /app
COPY --from=build /app/publish .
ENTRYPOINT ["dotnet", "EndlessQuests.Api.dll"]

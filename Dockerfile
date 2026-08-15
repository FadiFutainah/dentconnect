FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build

WORKDIR /src

COPY . .

RUN dotnet restore
RUN dotnet publish -c Release -o /app/publish

FROM mcr.microsoft.com/dotnet/aspnet:8.0

WORKDIR /app

COPY --from=build /app/publish .
RUN mkdir -p /app/uploads

EXPOSE 8090

ENV ASPNETCORE_URLS=http://+:8090

ENTRYPOINT ["dotnet", "DentalLab.Api.dll"]

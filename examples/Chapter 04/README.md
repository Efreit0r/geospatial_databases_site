# Данные для лекции 4

Примеры для практикума по большим геопространственным БД.

## ДЗЗ: `sentinel_scenes.geojson`, `aoi.geojson`

12 сцен Sentinel-2 L2A над Санкт-Петербургом (август 2024), упрощённые
метаданные из STAC-каталога Microsoft Planetary Computer:
`https://planetarycomputer.microsoft.com/api/stac/v1`.

Поля:

- `id` — идентификатор сцены;
- `datetime` — дата и время съёмки;
- `cloud_cover` — облачность, %;
- `platform` — Sentinel-2A/2B;
- `mgrs_tile` — тайл MGRS;
- `geometry` — контур сцены (EPSG:4326).

`aoi.geojson` — учебная область интереса (bbox Санкт-Петербурга).

## Метео: `weather_daily.csv`, `weather_stations.geojson`

Суточные данные за 2024 год для трёх городов из Open-Meteo Archive API:
`https://archive-api.open-meteo.com/`. Данные Open-Meteo распространяются
по лицензии CC BY 4.0; для учебного использования источник указан в слайдах.

`weather_daily.csv`:

- `station_id`, `station_name`, `lat`, `lon`;
- `date`;
- `tmax_c`, `tmin_c` — температуры, °C;
- `precip_mm` — осадки, мм.

`weather_stations.geojson` — три точки станций (EPSG:4326).

## Кадастр: `cadastral_parcels.geojson`, `cadastral_rights.csv`

**Учебные, синтетические участки**, не реальный кадастр. Сетка 5×5 участков
около Санкт-Петербурга; поля `parcel_id`, `cadastral_no`, `category`, `status`,
`area_m2`, `address`, `geometry` (EPSG:4326).

`cadastral_rights.csv`: `parcel_id`, `right_type`, `owner`, `registered_at`.

## Импорт

```bash
# ДЗЗ
ogr2ogr -f PostgreSQL PG:"dbname=geo_lab" \
  "Chapter 04/sentinel_scenes.geojson" -nln sentinel_scenes \
  -nlt PROMOTE_TO_MULTI -lco GEOMETRY_NAME=geom
ogr2ogr -f PostgreSQL PG:"dbname=geo_lab" \
  "Chapter 04/aoi.geojson" -nln aoi -lco GEOMETRY_NAME=geom

# Метео
ogr2ogr -f PostgreSQL PG:"dbname=geo_lab" \
  "Chapter 04/weather_stations.geojson" -nln weather_stations \
  -lco GEOMETRY_NAME=geom
psql -d geo_lab -c "CREATE TABLE weather_daily (
  station_id text, station_name text, lat double precision, lon double precision,
  date date, tmax_c double precision, tmin_c double precision, precip_mm double precision);"
psql -d geo_lab -c "\\copy weather_daily FROM 'Chapter 04/weather_daily.csv' CSV HEADER"

# Кадастр
ogr2ogr -f PostgreSQL PG:"dbname=geo_lab" \
  "Chapter 04/cadastral_parcels.geojson" -nln cadastral_parcels \
  -lco GEOMETRY_NAME=geom
psql -d geo_lab -c "CREATE TABLE cadastral_rights (
  parcel_id integer, right_type text, owner text, registered_at date);"
psql -d geo_lab -c "\\copy cadastral_rights FROM 'Chapter 04/cadastral_rights.csv' CSV HEADER"
```

Команды предполагают базу, где у вас есть права на создание таблиц. Если
`geo_lab` доступна только для чтения, создайте свою базу и замените имя.

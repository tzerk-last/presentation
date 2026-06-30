.PHONY: build run watch test clean docker-up docker-down migrate add-migration publish

build:
	dotnet build

run:
	dotnet run

watch:
	dotnet watch run

test:
	dotnet test --no-build --logger trx

clean:
	dotnet clean

docker-up:
	docker-compose up -d

docker-down:
	docker-compose down -v

migrate:
	dotnet ef database update

add-migration:
	dotnet ef migrations add $(name)

publish:
	dotnet publish -c Release -o publish/
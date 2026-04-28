#az group create --name rg-sb-document --location northeurope
az deployment sub create `
		--location northeurope `
		--name deploy-infra `
		--template-file infra/main.bicep `
		--parameters infra/parameter.json

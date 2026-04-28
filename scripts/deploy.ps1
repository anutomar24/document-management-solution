az group create --name rg-sb-document --location northeurope
az deployment group create `
		--resource-group rg-sb-document `
		--template-file infra/main.bicep `
		--parameters infra/parameter.json

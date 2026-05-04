#Step 1: preview the deployment
az deployment sub what-if `
  --location northeurope `
  --template-file infra/main.bicep `
  --parameters infra/parameter.json

#Step 2: deploy the infrastructure
az deployment sub create `
		--location northeurope `
		--name deploy-infra `
		--template-file infra/main.bicep `
		--parameters infra/parameter.json `
		--output table

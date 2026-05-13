targetScope = 'subscription'

param rgName string 
param location string 
param serviceBusName string
param queueName string
param storageAccountName string

// 1. Create Resource Group
resource rg 'Microsoft.Resources/resourceGroups@2022-09-01' = {
  name: rgName
  location: location
}

// 2. Deploy resources INSIDE that RG using module
module servicebus './modules/servicebus.bicep' = {
  name: 'deploy-servicebus1'
  scope: rg // use the resource group created above ; deployment scope is set to resource group level here
  params: {
    serviceBusName: serviceBusName
    queueName: queueName
  }
}

// 3. Deploy Storage
module storage './modules/storageaccount.bicep' = {
  name: 'deploy-storage'
  scope: rg
  params: {
    storageAccountName: storageAccountName
  }
}

// 4. Deploy Event Grid
module eventgrid './modules/eventgrid.bicep' = {
  name: 'deploy-eventgrid'
  scope: rg

  params: {
    storageId: storage.outputs.storageId
    queueId: servicebus.outputs.queueId
  }
}

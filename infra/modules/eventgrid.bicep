param storageId string
param queueId string

// Create a system topic for the storage account and then subscribe to blob created events, sending them to the service bus queue
// Note: Event Grid does not support direct subscription to storage accounts, so we need to create a system topic as an intermediary
// in short topic= source of events which is storage account in our case
//and subscription = destination of events, which is service bus queue in our case
resource systemTopic 'Microsoft.EventGrid/systemTopics@2022-06-15' = {
  name: 'storage-events'
  location: resourceGroup().location

  properties: {
    source: storageId
    topicType: 'Microsoft.Storage.StorageAccounts'
  }
}

resource eventSubscription 'Microsoft.EventGrid/systemTopics/eventSubscriptions@2022-06-15' = {
  name: 'blob-to-servicebus'
  parent: systemTopic

  properties: {
    destination: {
      endpointType: 'ServiceBusQueue'
      properties: {
        resourceId: queueId
      }
    }

    filter: {
      includedEventTypes: [
        'Microsoft.Storage.BlobCreated'
      ]
    }
  }
}



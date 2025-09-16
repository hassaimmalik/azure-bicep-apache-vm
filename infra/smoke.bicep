targetScope = 'resourceGroup'

// keep params minimal so validate/what-if run cleanly
param location string = resourceGroup().location

// Nested deployment with an empty template = no changes
resource noop 'Microsoft.Resources/deployments@2021-04-01' = {
  name: 'noop'
  properties: {
    mode: 'Incremental'
    template: {
      '$schema': 'https://schema.management.azure.com/schemas/2019-04-01/deploymentTemplate.json#'
      contentVersion: '1.0.0.0'
      resources: []
    }
  }
}

output rgName string = resourceGroup().name

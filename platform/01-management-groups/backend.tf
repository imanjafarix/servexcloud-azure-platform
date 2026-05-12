terraform {
  backend "azurerm" {
    # Tomt med flit. Värdena skickas in vid 'terraform init' nedan.
    # Detta är en best practice som heter "partial configuration".
  }
}
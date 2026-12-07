Feature: Search Product

  Background:
    * url baseUrl
    * header Authorization = "Bearer gorest_xy28GNq3yb73TI4xZCTxw9n2QP3vL8mYJjcyL24VJli33rZMf"
    * header Content-Type = "application/json"

  Scenario: Search a product
    * call read('createNewProduct.feature@create_successful_producto')
    Given path 'products/' + productId
    When method delete
    Then status 204
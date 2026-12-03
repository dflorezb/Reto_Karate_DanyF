Feature: Search Product

  Background:
    * url baseUrl
    * header Authorization = "Bearer gorest_L3Ekrjv0jtqBGnpetRrLZNea12kwEbRcCFq9eLTqF5d2vtPhv"
    * header Content-Type = "application/json"

  Scenario: Search a product
    * call read('createNewProduct.feature@create_successful_producto')
    Given path 'products/' + productId
    When method delete
    Then status 204
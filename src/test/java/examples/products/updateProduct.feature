Feature: Search Product

  Background:
    * url baseUrl
    * header Authorization = 'Bearer ' + token
    * header Content-Type = "application/json"

  Scenario: Search a product
    * call read('createNewProduct.feature@create_successful_producto')
    Given path 'products/' + productId
    And request {"category_id":"019b77b6-6200-7bfb-a0c4-a9168a750ef8"}
    When method patch
    Then status 200
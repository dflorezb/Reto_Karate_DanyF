Feature: Search Product

  Background:
    * url baseUrl
    * header Authorization = "Bearer gorest_z0JhgVjRpw4hc2KRnSYGC0WSBHqRC589NhcYuY4eAZI03WdO8"
    * header Content-Type = "application/json"

  Scenario: Search a product
    * call read('createNewProduct.feature@create_successful_producto')
    Given path 'products/' + productId
    When method delete
    Then status 204
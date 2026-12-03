Feature: Create Product

  Background:
    * url baseUrl
    * path 'products'
    * header Authorization = "Bearer gorest_L3Ekrjv0jtqBGnpetRrLZNea12kwEbRcCFq9eLTqF5d2vtPhv"
    * header Content-Type = "application/json"

    @create_successful_producto
    Scenario: Create a new product
      * def sku = 'EL-' + java.util.UUID.randomUUID()
      Given request {"category_id":"019b7711-9680-7f6c-be55-ea4c29662220","sku":"#(sku)","name":"Wireless earbuds","price_minor":249900,"currency":"INR"}
      When method post
      Then status 201
      And match $.sku contains sku
      And match responseType == 'json'
      * def productId = $.id
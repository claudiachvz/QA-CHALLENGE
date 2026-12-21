Feature: CRUD de mascotas en Swagger Petstore

  Cada escenario es independiente: crea su propia mascota con un id aleatorio
  y valida tanto el status como el contenido de la respuesta.

  Background:
    * url baseUrl
    * configure retry = { count: 5, interval: 1000 }

  Scenario: Crear una mascota
    * def id = nuevoId()
    * def mascota = read('mascota.json')
    Given path 'pet'
    And request mascota
    When method post
    Then status 200
    And match response.id == id
    And match response.name == 'doggie'
    And match response.status == 'available'
    And match response.category.name == 'perros'

  Scenario: Consultar una mascota por id
    * def creada = call read('crear-mascota.feature')
    * def id = creada.id
    Given path 'pet', id
    And retry until responseStatus == 200
    When method get
    Then status 200
    And match response.id == id
    And match response.name == 'doggie'
    And match response.status == 'available'

  Scenario: Editar el nombre y el estado de una mascota
    * def creada = call read('crear-mascota.feature')
    * def id = creada.id
    * def cambio = creada.mascota
    * set cambio.name = 'doggie_modificado'
    * set cambio.status = 'sold'
    Given path 'pet'
    And request cambio
    When method put
    Then status 200
    And match response.id == id
    And match response.name == 'doggie_modificado'
    And match response.status == 'sold'

    Given path 'pet', id
    And retry until responseStatus == 200 && response.name == 'doggie_modificado'
    When method get
    Then status 200
    And match response.status == 'sold'

  Scenario: Borrar una mascota
    * def creada = call read('crear-mascota.feature')
    * def id = creada.id
    Given path 'pet', id
    And header api_key = 'special-key'
    And retry until responseStatus == 200
    When method delete
    Then status 200
    And match response.message == id + ''

    Given path 'pet', id
    And retry until responseStatus == 404
    When method get
    Then status 404
    And match response.message == 'Pet not found'

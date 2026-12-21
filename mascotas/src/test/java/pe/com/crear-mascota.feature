@ignore
Feature: Paso reutilizable para crear una mascota

  Scenario: Crear mascota de prueba
    * def id = nuevoId()
    * def mascota = read('mascota.json')
    Given url baseUrl
    And path 'pet'
    And request mascota
    When method post
    Then status 200
    And match response.id == id

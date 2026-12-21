"""Flujo de navegación en la web de RENIEC con Selenium WebDriver.

Recorre: Servicios en línea > Peruanos en el Extranjero > Consulados en el mundo >
Lista de Consulados, cambia a la pestaña nueva y busca el consulado de "Cuenca".
Usa esperas explícitas (WebDriverWait) en lugar de pausas fijas.
"""

import os

from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.support import expected_conditions as EC
from selenium.webdriver.support.ui import WebDriverWait

URL = "https://www.reniec.gob.pe/portal/masServiciosLinea.htm"
CIUDAD = "Cuenca"
TIMEOUT = 15


def click_enlace(wait, texto):
    locator = (By.XPATH, f'//a[contains(text(),"{texto}")]')
    wait.until(EC.element_to_be_clickable(locator)).click()


def main():
    opciones = webdriver.ChromeOptions()
    if os.getenv("HEADLESS") == "1":
        opciones.add_argument("--headless=new")
    driver = webdriver.Chrome(options=opciones)
    wait = WebDriverWait(driver, TIMEOUT)
    try:
        driver.get(URL)
        ventana_principal = driver.current_window_handle

        click_enlace(wait, "Peruanos en el Extranjero")
        click_enlace(wait, "CONSULADOS EN EL MUNDO")
        click_enlace(wait, "Lista de Consulados en el mundo")

        wait.until(EC.number_of_windows_to_be(2))
        nueva = [w for w in driver.window_handles if w != ventana_principal][0]
        driver.switch_to.window(nueva)

        buscador = wait.until(EC.visibility_of_element_located((By.ID, "txtSearch")))
        buscador.send_keys(CIUDAD)
        wait.until(
            EC.element_to_be_clickable((By.XPATH, '//img[@class="imgSearchLupa"]'))
        ).click()

        assert buscador.get_attribute("value") == CIUDAD, "El buscador no tiene el texto esperado"
        print(f"Búsqueda de '{CIUDAD}' realizada correctamente")

        driver.switch_to.window(ventana_principal)
    finally:
        driver.quit()


if __name__ == "__main__":
    main()

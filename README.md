# Instaladores de Firmador NISSIO

Requiere Maven, JDK 21 y el proyecto Signer en ../../signer. Para otra ubicación
definí SIGNER_DIR con la ruta absoluta del repositorio. Instalá primero la versión
de Signer del POM con mvn install desde el proyecto base.

Desde este directorio ejecutá:

~~~sh
mvn package "-Dmaven.jar.forceCreation=true"
~~~

En Windows con NSIS ejecutá `.\build.ps1` en PowerShell. Usa el runtime del
proyecto base o el que indiques con `-RuntimePath C:\ruta\runtime`.

En Linux con dpkg-deb o rpmbuild ejecutá `bash package.sh deb` o
`bash package.sh rpm`. Por defecto incluye Java con jlink. Para usar Java 21
del equipo de destino ejecutá `SYSTEM_JAVA=1 bash package.sh deb` o su variante rpm.

Los resultados quedan en target. El nombre del instalador, el ícono, el editor
y el contacto Debian se configuran en src/main/resources/signer.properties.
El artifactId identifica el paquete y la versión del POM también selecciona Signer.

Las extensiones originales usan ar.com.nissio.signer. En Windows queda activa
la última instalación. En Linux instalá una sola variante por equipo porque
comparten los mismos manifiestos.

# =============================
# Etapa 1: Build com Maven
# =============================
FROM maven:3.9.9-eclipse-temurin-17 AS build
WORKDIR /app

# Copia o POM e baixa dependências
COPY pom.xml .
RUN mvn dependency:go-offline

# Copia o código fonte
COPY src ./src

# Executa apenas testes unitários (exclui integração)
RUN mvn clean test -B -e -DtrimStackTrace=false -Dtest=!*IntegrationTest* || \
    (echo "===== ❌ TESTES UNITÁRIOS FALHARAM! EXIBINDO RELATÓRIOS =====" && \
     cat target/surefire-reports/*.txt || true && exit 1)

# Gera o JAR final (sem reexecutar testes)
RUN mvn clean package -DskipTests

# =============================
# Etapa 2: Runtime (Execução)
# =============================
FROM eclipse-temurin:17-jdk
WORKDIR /app

# Copia o artefato do build
COPY --from=build /app/target/*.jar app.jar

EXPOSE 8080

# Comando de inicialização
ENTRYPOINT ["java", "-jar", "app.jar"]

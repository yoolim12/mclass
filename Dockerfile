# docker hub에서 jdk 이미지 다운로드
FROM eclipse-temurin:17-jdk

WORKDIR /app

# COPY <원본> <복사본> - 어제 다운받은 demo~.jar를 app.jar로 바꾼 뒤에, 컨테이너에 app.jar라는 이름으로 넣을거다.
COPY app.jar app.jar

# 젠킨스에서 전달받은 파일을 컨테이너 내에 이 위치(/app/application.properties)에 넣는다.
COPY application-prod.properties /app/application.properties

EXPOSE 8081

# docker run 하게 되면은 이것도 같이 실행하게 된다.
ENTRYPOINT ["java", "-jar", "app.jar"]
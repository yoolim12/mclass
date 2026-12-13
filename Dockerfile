# docker hub에서 jdk 이미지 다운로드
FROM eclipse-temurin:17-jdk

WORKDIR /app

# COPY <원본> <복사본> - 어제 다운받은 demo~.jar를 app.jar로 바꾼 뒤에, 컨테이너에 app.jar라는 이름으로 넣을거다.
COPY app.jar app.jar

EXPOSE 8081

# docker run 하게 되면은 이것도 같이 실행하게 된다.
ENTRYPOINT ["java", "-jar", "app.jar"]
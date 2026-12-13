pipeline {
    agent any // 어떤 서버에서든 실행 가능

    tools { // maven을 쓸건데, 이걸 쓰려면 tools 선언 필요
        maven 'maven 3.9.12' // Jenkins Tools에 등록한 이름
    }

    environment {}

    stages {
        stage('Git Checkout') {
            steps {
                // Jenkins가 연결된 Git 저장소에서 최신 코드 체크아웃
                checkout scm
            }
        }
    }
}
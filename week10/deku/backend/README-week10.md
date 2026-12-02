# MovieLog 백엔드 10주차

9주차 API를 이어받아 실행 환경 설정과 배포 준비를 분리했습니다. 로컬과 운영 모두 기존 `member`, `rating`, `favorite` 스키마를 검증하며 시작합니다.

## 로컬 실행

1. MySQL에 `movie_db`를 만들고 `src/main/resources/db/01_schema.sql`을 실행합니다. 기존 9주차 DB를 쓴다면 `.env`의 `DB_NAME`을 그 DB 이름으로 맞춥니다.
2. `.env.example`을 `.env`로 복사하고 `DB_USER`, `DB_PASSWORD`, `JWT_SECRET`을 채웁니다. `.env`는 Git 추적에서 제외됩니다.
3. `SPRING_PROFILES_ACTIVE=local ./gradlew bootRun`으로 실행합니다.
4. `./gradlew test`와 `./gradlew build`로 테스트와 JAR 생성을 확인합니다. 테스트는 별도의 H2 DB를 사용합니다.

## 운영 설정과 배포

운영 서버는 Java 21, 같은 VPC의 비공개 MySQL RDS, EC2 보안 그룹을 준비합니다. RDS 보안 그룹의 3306 소스는 EC2 보안 그룹으로 제한하고, EC2의 SSH 22 소스는 본인 IP로 제한합니다. 앱 포트 8080은 API를 호출할 대상 범위에서 엽니다. AWS 리소스의 예상 비용을 확인하고 실습 종료 후 중지 또는 삭제합니다.

RDS에서 `movie_db`를 만든 다음 EC2의 MySQL 클라이언트로 `01_schema.sql`을 **최초 한 번** 적용합니다. 스키마에 이미 데이터가 있다면 적용 전에 백업과 변경 내용을 확인합니다. 운영 프로필의 SQL 자동 초기화는 `never`, JPA DDL 정책은 `validate`입니다.

`./gradlew build`가 성공하면 `build/libs/`의 실행 JAR을 EC2로 복사합니다. EC2에서 `SPRING_PROFILES_ACTIVE=prod`, `DB_HOST`, `DB_USER`, `DB_PASSWORD`, `JWT_SECRET`, `FRONTEND_ORIGIN`을 환경변수로 전달합니다. 비밀 값은 셸 히스토리나 화면에 남기지 않습니다. `FRONTEND_ORIGIN`에는 경로 없이 `https://...` 형식의 프론트 Origin을 지정합니다. `CORS_ALLOWED_ORIGINS` 기본값은 `http://localhost:5173`이며 두 Origin이 함께 허용됩니다.

```sh
# 로컬: 실제 JAR 파일명을 확인한 뒤 복사
./gradlew build
ls build/libs/*.jar
scp -i <키파일> build/libs/<실행-JAR>.jar ec2-user@<EC2-주소>:~/movie-app.jar

# EC2: 환경변수를 전달한 뒤 실행
nohup java -jar ~/movie-app.jar > ~/movie-app.log 2>&1 &
tail -n 50 ~/movie-app.log
curl -I http://localhost:8080/swagger-ui.html
```

SSH 연결을 종료한 뒤 외부에서 `http://<EC2-주소>:8080/swagger-ui.html`과 핵심 API를 다시 확인합니다. HTTPS 프론트가 HTTP API를 호출하면 브라우저가 혼합 콘텐츠로 막을 수 있으므로, 실제 HTTPS 연동에는 API에도 HTTPS가 필요합니다.

## API 점검 순서

1. `POST /members` → 201
2. `POST /auth/login` → 200, 토큰 수신
3. 토큰 없이 `GET /members/me` → 401, 토큰 포함 → 200
4. `POST /ratings` → 201, `GET /members/{memberId}/ratings`에서 조회
5. `POST /favorites` → 201, `GET /favorites/{movieId}`와 `GET /favorites`에서 조회
6. 빈 목록과 중복 등록 → 기존 `isSuccess`, `code`, `message`, `result` 형식 확인

응답 화면을 캡처하기 전에 토큰, 비밀번호, JWT 키, 키 파일 경로와 DB 접속 정보를 가립니다.

## 2026-11-30 실제 배포 확인

- 학습용 API: `http://43.202.45.118:8080` (Swagger: `/swagger-ui.html`, OpenAPI: `/v3/api-docs`)
- MovieLog 전용 EC2: Amazon Linux 2023 `t3.micro`, Java 21, `movielog.service`로 재부팅 후 자동 실행
- MovieLog 전용 RDS: 비공개 MySQL 8.0 `db.t4g.micro`, `movie_db`, 20 GiB. `member`, `rating`, `favorite` 스키마 적용
- EC2의 SSH 22는 배포 시점 개발자 IP로 제한하고 HTTP 8080을 열었습니다. RDS 3306은 MovieLog EC2 보안 그룹에서만 허용합니다.
- RDS 암호는 AWS 관리형 비밀 저장소에서 관리합니다. EC2 실행 환경 파일은 `/home/ec2-user/movie-app.env`에 권한 `600`으로 저장했고 Git에는 포함하지 않았습니다. `FRONTEND_ORIGIN`은 아직 배포 프론트 주소를 받지 않아 로컬 개발 주소로 설정했습니다.
- SSH 연결을 종료한 뒤에도 서비스가 `active`이고 외부 `/v3/api-docs`가 HTTP 200으로 응답했습니다. 외부 주소의 회원가입 201, 로그인 200, 무인증 401, 평점·즐겨찾기 등록 201, 중복 즐겨찾기 409와 CORS 사전 요청을 확인했습니다.
- 테스트 46개 통과 및 배포 응답 캡처: [테스트](evidence/01-test-results.jpg), [회원가입·로그인](evidence/02-auth.jpg), [평점·즐겨찾기](evidence/03-records.jpg). API 화면은 실제 외부 HTTP 응답을 민감 값만 가린 보고서로 표시해 캡처했습니다. 로그인 토큰은 가렸고 비밀번호·JWT 키·DB 엔드포인트는 화면에 표시하지 않았습니다.
- [AWS 리소스 정리 계획](evidence/cleanup-plan.md). EC2를 중지했다가 다시 켜면 퍼블릭 IP가 바뀔 수 있습니다. 정리 전 과제 인증 화면을 저장하세요.

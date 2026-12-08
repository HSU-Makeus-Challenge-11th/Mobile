package com.umc.movie.config;

import com.umc.movie.interceptor.AuthInterceptor;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.CorsRegistry;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
@RequiredArgsConstructor
public class WebConfig implements WebMvcConfigurer {

    private final AuthInterceptor authInterceptor;

    // 허용할 프론트 주소는 환경마다 다르므로 코드에 적지 않고 설정(cors.allowed-origin)에서 받습니다.
    @Value("${cors.allowed-origin}")
    private String allowedOrigin;

    @Override
    public void addCorsMappings(CorsRegistry registry) {
        registry.addMapping("/**") // 모든 경로에 대해
                .allowedOrigins(allowedOrigin) // 설정에 적힌 출처에서 오는 요청만 허용
                .allowedMethods("GET", "POST", "PATCH", "DELETE")
                .allowedHeaders("*");
    }

    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        registry.addInterceptor(authInterceptor)
                // 일단 모든 경로를 잠그고
                .addPathPatterns("/**")
                // 로그인 없이도 써야 하는 경로만 예외로 열어줍니다
                .excludePathPatterns(
                        "/auth/**", // 로그인
                        "/members", // 회원가입 (POST /members)
                        "/members/nickname/**", // 닉네임 중복 체크
                        "/members/email/**", // 이메일 중복 체크
                        "/members/*/ratings", // 유저별 평점 조회 (누구나 볼 수 있는 목록)
                        "/swagger-ui/**", // Swagger UI 화면 (HTML, JS, CSS)
                        "/swagger-ui.html", // Swagger UI로 이동시켜 주는 주소
                        "/v3/api-docs/**", // Swagger UI가 읽어 가는 API 문서(JSON)
                        "/error" // 스프링이 내부적으로 쓰는 경로
                );
    }
}
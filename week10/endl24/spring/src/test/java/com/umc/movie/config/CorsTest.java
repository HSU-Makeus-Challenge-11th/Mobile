package com.umc.movie.config;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.HttpHeaders;
import org.springframework.test.web.servlet.MockMvc;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.options;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

// 허용할 프론트 주소를 설정값으로 바꿔 넣고, 그 주소만 통과하는지 확인합니다.
@SpringBootTest(properties = "cors.allowed-origin=https://front.example.com")
@AutoConfigureMockMvc
class CorsTest {

    @Autowired
    private MockMvc mockMvc;

    @Test
    @DisplayName("설정에 적힌 출처의 사전 요청은 허용 헤더와 함께 통과한다")
    void preflightFromAllowedOrigin() throws Exception {
        mockMvc.perform(options("/members/me")
                        .header(HttpHeaders.ORIGIN, "https://front.example.com")
                        .header(HttpHeaders.ACCESS_CONTROL_REQUEST_METHOD, "GET")
                        .header(HttpHeaders.ACCESS_CONTROL_REQUEST_HEADERS, "Authorization"))
                .andExpect(status().isOk())
                .andExpect(header().string(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN, "https://front.example.com"));
    }

    @Test
    @DisplayName("설정에 없는 출처의 사전 요청은 403으로 거절한다")
    void preflightFromOtherOrigin() throws Exception {
        mockMvc.perform(options("/members/me")
                        .header(HttpHeaders.ORIGIN, "http://localhost:5173")
                        .header(HttpHeaders.ACCESS_CONTROL_REQUEST_METHOD, "GET"))
                .andExpect(status().isForbidden())
                .andExpect(header().doesNotExist(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN));
    }
}

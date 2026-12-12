package com.portfolio.booking.support;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.jayway.jsonpath.JsonPath;
import java.nio.charset.StandardCharsets;
import org.junit.jupiter.api.BeforeEach;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.security.test.web.servlet.setup.SecurityMockMvcConfigurers;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.MvcResult;
import org.springframework.test.web.servlet.request.MockHttpServletRequestBuilder;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.context.WebApplicationContext;

/**
 * Base class for HTTP-level tests. MockMvc sends requests through the real Spring MVC stack and the real
 * security filters without opening a network port. Tokens are obtained the real way: by calling the login API.
 */
public abstract class ApiTest extends IntegrationTest {

    @Autowired
    private WebApplicationContext context;

    protected MockMvc mvc;

    @BeforeEach
    void setUpMockMvc() {
        mvc = MockMvcBuilders.webAppContextSetup(context)
                .apply(SecurityMockMvcConfigurers.springSecurity())
                .build();
    }

    /** Registers through the API and returns the response body (tokens + user). */
    protected String register(String email, String role) throws Exception {
        return body(mvc.perform(json(post("/api/v1/auth/register"), """
                        {"email":"%s","password":"%s","displayName":"Test User","role":"%s"}"""
                        .formatted(email, TestFixtures.PASSWORD, role)))
                .andExpect(status().isCreated())
                .andReturn());
    }

    protected String accessTokenOf(String tokenResponse) {
        return JsonPath.read(tokenResponse, "$.accessToken");
    }

    protected String refreshTokenOf(String tokenResponse) {
        return JsonPath.read(tokenResponse, "$.refreshToken");
    }

    protected static MockHttpServletRequestBuilder json(MockHttpServletRequestBuilder request, String body) {
        return request.contentType(MediaType.APPLICATION_JSON).characterEncoding(StandardCharsets.UTF_8).content(body);
    }

    protected static MockHttpServletRequestBuilder bearer(MockHttpServletRequestBuilder request, String token) {
        return request.header(HttpHeaders.AUTHORIZATION, "Bearer " + token);
    }

    protected static String body(MvcResult result) throws Exception {
        return result.getResponse().getContentAsString(StandardCharsets.UTF_8);
    }
}

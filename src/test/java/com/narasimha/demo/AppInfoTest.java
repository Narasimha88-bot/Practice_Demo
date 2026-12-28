package com.narasimha.demo;

import static org.junit.jupiter.api.Assertions.assertEquals;
import org.junit.jupiter.api.Test;

class AppInfoTest {
    @Test
    void statusIsUp() {
        assertEquals("UP", AppInfo.status());
    }
}

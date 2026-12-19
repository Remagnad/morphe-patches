package com.google.api.client.util;

import r7.c;
import r7.d;
import r7.e;

/* JADX INFO: loaded from: classes.dex */
public class Base64 {
    private Base64() {
    }

    public static byte[] decodeBase64(byte[] bArr) {
        return decodeBase64(StringUtils.newStringUtf8(bArr));
    }

    public static byte[] encodeBase64(byte[] bArr) {
        return StringUtils.getBytesUtf8(encodeBase64String(bArr));
    }

    public static String encodeBase64String(byte[] bArr) {
        if (bArr == null) {
            return null;
        }
        return e.f21325c.c(bArr);
    }

    public static byte[] encodeBase64URLSafe(byte[] bArr) {
        return StringUtils.getBytesUtf8(encodeBase64URLSafeString(bArr));
    }

    public static String encodeBase64URLSafeString(byte[] bArr) {
        if (bArr == null) {
            return null;
        }
        c cVar = e.f21326d;
        Character ch2 = cVar.f21328b;
        c cVarG = cVar;
        if (ch2 != null) {
            cVarG = cVar.g(cVar.f21327a);
        }
        return cVarG.c(bArr);
    }

    public static byte[] decodeBase64(String str) {
        if (str == null) {
            return null;
        }
        try {
            return e.f21325c.a(str);
        } catch (IllegalArgumentException e3) {
            if (e3.getCause() instanceof d) {
                return e.f21326d.a(str.trim());
            }
            throw e3;
        }
    }
}

package com.samsung.context.sdk.samsunganalytics.internal.connection;

import com.google.api.client.http.HttpMethods;

/* JADX INFO: loaded from: classes2.dex */
public enum HttpMethod {
    GET(HttpMethods.GET),
    POST(HttpMethods.POST);

    String method;

    HttpMethod(String str) {
        this.method = str;
    }

    public String getMethod() {
        return this.method;
    }
}

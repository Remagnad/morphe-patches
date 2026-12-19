package com.google.api.client.auth.oauth;

/* JADX INFO: loaded from: classes.dex */
public interface OAuthSigner {
    String computeSignature(String str);

    String getSignatureMethod();
}

package com.google.api.client.auth.oauth2;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public interface CredentialStore {
    void delete(String str, Credential credential);

    boolean load(String str, Credential credential);

    void store(String str, Credential credential);
}

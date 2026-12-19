package com.google.api.client.googleapis.batch;

import com.google.api.client.http.HttpHeaders;

/* JADX INFO: loaded from: classes.dex */
public interface BatchCallback<T, E> {
    void onFailure(E e3, HttpHeaders httpHeaders);

    void onSuccess(T t10, HttpHeaders httpHeaders);
}

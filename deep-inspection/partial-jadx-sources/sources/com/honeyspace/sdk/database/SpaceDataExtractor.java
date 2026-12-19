package com.honeyspace.sdk.database;

import kotlin.coroutines.Continuation;

/* JADX INFO: loaded from: classes.dex */
public interface SpaceDataExtractor {
    Object extract(String str, Continuation<? super byte[]> continuation);
}

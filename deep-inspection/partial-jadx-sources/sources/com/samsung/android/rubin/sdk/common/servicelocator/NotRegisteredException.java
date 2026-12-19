package com.samsung.android.rubin.sdk.common.servicelocator;

import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class NotRegisteredException extends Exception {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public NotRegisteredException(String str) {
        super(str);
        k.m(str, "msg");
    }
}

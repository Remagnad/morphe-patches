package com.samsung.android.rubin.sdk.module.fence.model;

import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class ContextFenceRequestKt {
    public static final com.samsung.android.rubin.fence.ContextFenceRequest toOriginalModel(ContextFenceRequest contextFenceRequest) {
        k.m(contextFenceRequest, "<this>");
        com.samsung.android.rubin.fence.ContextFenceRequest contextFenceRequest2 = new com.samsung.android.rubin.fence.ContextFenceRequest(contextFenceRequest.getKey());
        contextFenceRequest2.getContextConditions().addAll(contextFenceRequest.getContextConditions());
        return contextFenceRequest2;
    }

    public static final ContextFenceRequest toSdkModel(com.samsung.android.rubin.fence.ContextFenceRequest contextFenceRequest) {
        k.m(contextFenceRequest, "<this>");
        return new ContextFenceRequest(contextFenceRequest.getKey(), contextFenceRequest.getContextConditions());
    }
}

package com.honeyspace.common.utils;

import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class BooleanExtensionKt {
    /* JADX INFO: renamed from: else, reason: not valid java name */
    public static final boolean m62else(boolean z2, um.a aVar) {
        k.m(aVar, "block");
        if (!z2) {
            aVar.mo181invoke();
        }
        return z2;
    }

    public static final boolean then(boolean z2, um.a aVar) {
        k.m(aVar, "block");
        if (z2) {
            aVar.mo181invoke();
        }
        return z2;
    }
}

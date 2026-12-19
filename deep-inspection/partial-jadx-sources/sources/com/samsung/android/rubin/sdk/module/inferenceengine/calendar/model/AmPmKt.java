package com.samsung.android.rubin.sdk.module.inferenceengine.calendar.model;

import gi.k;
import rg.b;

/* JADX INFO: loaded from: classes2.dex */
public final class AmPmKt {
    public static final AmPm toSdkAmPm(b bVar) {
        k.m(bVar, "<this>");
        String string = bVar.toString();
        AmPm amPm = AmPm.ND;
        try {
            return AmPm.valueOf(string);
        } catch (IllegalArgumentException | NullPointerException unused) {
            return amPm;
        }
    }
}

package com.honeyspace.core.repository;

import com.honeyspace.sdk.source.entity.SettingsKey;

/* JADX INFO: loaded from: classes.dex */
public abstract /* synthetic */ class z {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f6193a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final /* synthetic */ int[] f6194b;

    static {
        int[] iArr = new int[SettingsKey.Type.values().length];
        try {
            iArr[SettingsKey.Type.GLOBAL.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr[SettingsKey.Type.SECURE.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        try {
            iArr[SettingsKey.Type.SYSTEM.ordinal()] = 3;
        } catch (NoSuchFieldError unused3) {
        }
        f6193a = iArr;
        int[] iArr2 = new int[SettingsKey.Data.values().length];
        try {
            iArr2[SettingsKey.Data.INT.ordinal()] = 1;
        } catch (NoSuchFieldError unused4) {
        }
        try {
            iArr2[SettingsKey.Data.STRING.ordinal()] = 2;
        } catch (NoSuchFieldError unused5) {
        }
        try {
            iArr2[SettingsKey.Data.FLOAT.ordinal()] = 3;
        } catch (NoSuchFieldError unused6) {
        }
        f6194b = iArr2;
    }
}

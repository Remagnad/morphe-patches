package com.honeyspace.core.repository;

import com.honeyspace.sdk.source.entity.ThemeItem;

/* JADX INFO: loaded from: classes.dex */
public abstract /* synthetic */ class x0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f6176a;

    static {
        int[] iArr = new int[ThemeItem.values().length];
        try {
            iArr[ThemeItem.HOME_TITLE_COLOR.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr[ThemeItem.BADGE_BG_COLOR.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        try {
            iArr[ThemeItem.BADGE_TEXT_COLOR.ordinal()] = 3;
        } catch (NoSuchFieldError unused3) {
        }
        try {
            iArr[ThemeItem.TEXT_SHADOW_COLOR.ordinal()] = 4;
        } catch (NoSuchFieldError unused4) {
        }
        try {
            iArr[ThemeItem.EXTERNAL_APPS_INPUT_PRIMARY_COLOR.ordinal()] = 5;
        } catch (NoSuchFieldError unused5) {
        }
        try {
            iArr[ThemeItem.TITLE_BACKGROUND.ordinal()] = 6;
        } catch (NoSuchFieldError unused6) {
        }
        try {
            iArr[ThemeItem.COUNTER_BUBBLE.ordinal()] = 7;
        } catch (NoSuchFieldError unused7) {
        }
        f6176a = iArr;
    }
}

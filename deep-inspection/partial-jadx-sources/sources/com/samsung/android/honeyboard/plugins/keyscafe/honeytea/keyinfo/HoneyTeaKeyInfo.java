package com.samsung.android.honeyboard.plugins.keyscafe.honeytea.keyinfo;

import com.samsung.android.honeyboard.plugins.annotations.ProvidesInterface;

/* JADX INFO: loaded from: classes2.dex */
@ProvidesInterface(version = 1)
public class HoneyTeaKeyInfo {
    public static final int VERSION = 1;
    public final int keyCode;
    public final int keyColorType;
    public final String keyLabel;
    public final int keyType;
    public final int rowIndex;

    public HoneyTeaKeyInfo(int i6, String str, int i10, int i11, int i12) {
        this.keyCode = i6;
        this.keyLabel = str;
        this.rowIndex = i10;
        this.keyType = i11;
        this.keyColorType = i12;
    }
}

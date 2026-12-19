package com.samsung.context.sdk.samsunganalytics.internal.sender;

/* JADX INFO: loaded from: classes2.dex */
public enum LogType {
    DEVICE("dvc"),
    UIX("uix");

    String abbrev;

    LogType(String str) {
        this.abbrev = str;
    }

    public String getAbbrev() {
        return this.abbrev;
    }
}

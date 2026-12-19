package com.samsung.context.sdk.samsunganalytics.internal.policy;

/* JADX INFO: loaded from: classes2.dex */
public class AppQuota {
    private int dataQuota;
    private int dataUsed;
    private int loadedSize;
    private int wifiQuota;
    private int wifiUsed;

    public int getDataQuota() {
        return this.dataQuota;
    }

    public int getDataUsed() {
        return this.dataUsed;
    }

    public int getLoadedSize() {
        return this.loadedSize;
    }

    public int getWifiQuota() {
        return this.wifiQuota;
    }

    public int getWifiUsed() {
        return this.wifiUsed;
    }

    public void setDataQuota(int i6) {
        this.dataQuota = i6;
    }

    public void setDataUsed(int i6) {
        this.dataUsed = i6;
    }

    public void setLoadedSize(int i6) {
        this.loadedSize = i6;
    }

    public void setWifiQuota(int i6) {
        this.wifiQuota = i6;
    }

    public void setWifiUsed(int i6) {
        this.wifiUsed = i6;
    }
}

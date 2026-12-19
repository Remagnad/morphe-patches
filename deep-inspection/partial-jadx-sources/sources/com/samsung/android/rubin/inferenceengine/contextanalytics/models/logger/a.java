package com.samsung.android.rubin.inferenceengine.contextanalytics.models.logger;

import java.util.TimeZone;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {
    protected long mTime;
    protected String mTimeZoneId = TimeZone.getDefault().getID();

    public a(long j10) {
        this.mTime = j10;
    }

    public long getTime() {
        return this.mTime;
    }

    public String getTimeZoneId() {
        return this.mTimeZoneId;
    }

    public void setTime(long j10) {
        this.mTime = j10;
    }

    public void setTimeZoneId(String str) {
        this.mTimeZoneId = str;
    }
}

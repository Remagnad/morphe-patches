package com.samsung.context.sdk.samsunganalytics.internal.sender;

/* JADX INFO: loaded from: classes2.dex */
public class SimpleLog {
    private String _id;
    private String data;
    private long timestamp;
    private LogType type;

    public SimpleLog() {
    }

    public String getData() {
        return this.data;
    }

    public String getId() {
        return this._id;
    }

    public long getTimestamp() {
        return this.timestamp;
    }

    public LogType getType() {
        return this.type;
    }

    public void setData(String str) {
        this.data = str;
    }

    public void setId(String str) {
        this._id = str;
    }

    public void setTimestamp(long j10) {
        this.timestamp = j10;
    }

    public void setType(LogType logType) {
        this.type = logType;
    }

    public SimpleLog(long j10, String str, LogType logType) {
        this("", j10, str, logType);
    }

    public SimpleLog(String str, long j10, String str2, LogType logType) {
        this._id = str;
        this.timestamp = j10;
        this.data = str2;
        this.type = logType;
    }
}

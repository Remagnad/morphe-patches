package com.android.systemui.log;

import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class LogcatEchoTrackerProd implements LogcatEchoTracker {
    private final boolean logInBackgroundThread;

    @Override // com.android.systemui.log.LogcatEchoTracker
    public boolean getLogInBackgroundThread() {
        return this.logInBackgroundThread;
    }

    @Override // com.android.systemui.log.LogcatEchoTracker
    public boolean isBufferLoggable(String str, LogLevel logLevel) {
        k.m(str, "bufferName");
        k.m(logLevel, "level");
        return logLevel.compareTo(LogLevel.WARNING) >= 0;
    }

    @Override // com.android.systemui.log.LogcatEchoTracker
    public boolean isTagLoggable(String str, LogLevel logLevel) {
        k.m(str, "tagName");
        k.m(logLevel, "level");
        return logLevel.compareTo(LogLevel.WARNING) >= 0;
    }
}

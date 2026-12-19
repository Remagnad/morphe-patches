package com.samsung.android.gtscell.log;

import gi.k;
import nm.j;

/* JADX INFO: loaded from: classes2.dex */
public abstract class GLoggerBase implements GLogger {
    private final GLogger.DebugLevel debugLevel;
    private final String tag;

    public GLoggerBase(GLogger.DebugLevel debugLevel, String str) {
        k.n(debugLevel, "debugLevel");
        k.n(str, "tag");
        this.debugLevel = debugLevel;
        this.tag = str;
    }

    @Override // com.samsung.android.gtscell.log.GLogger
    public void debug(String str, Object... objArr) {
        k.n(str, "msg");
        k.n(objArr, "obj");
        GLogger.Level level = this.debugLevel.getLevel();
        GLogger.Level level2 = GLogger.Level.DEBUG;
        if (level.compareTo(level2) >= 0) {
            message(level2, this.tag + ' ' + str + ' ' + j.j1(objArr, " ", 100, 54), null);
        }
    }

    @Override // com.samsung.android.gtscell.log.GLogger
    public void error(Throwable th2, String str, Object... objArr) {
        k.n(th2, "throwable");
        k.n(str, "msg");
        k.n(objArr, "obj");
        GLogger.Level level = this.debugLevel.getLevel();
        GLogger.Level level2 = GLogger.Level.ERROR;
        if (level.compareTo(level2) >= 0) {
            message(level2, this.tag + ' ' + str + ' ' + j.j1(objArr, " ", 100, 54), th2);
        }
    }

    @Override // com.samsung.android.gtscell.log.GLogger
    public void info(String str, Object... objArr) {
        k.n(str, "msg");
        k.n(objArr, "obj");
        GLogger.Level level = this.debugLevel.getLevel();
        GLogger.Level level2 = GLogger.Level.INFO;
        if (level.compareTo(level2) >= 0) {
            message(level2, this.tag + ' ' + str + ' ' + j.j1(objArr, " ", 100, 54), null);
        }
    }

    public abstract void message(GLogger.Level level, String str, Throwable th2);

    @Override // com.samsung.android.gtscell.log.GLogger
    public GLogger setLevel(GLogger.Level level) {
        k.n(level, "level");
        this.debugLevel.setLevel(level);
        return this;
    }

    @Override // com.samsung.android.gtscell.log.GLogger
    public void warning(Throwable th2, String str, Object... objArr) {
        k.n(th2, "throwable");
        k.n(str, "msg");
        k.n(objArr, "obj");
        GLogger.Level level = this.debugLevel.getLevel();
        GLogger.Level level2 = GLogger.Level.WARNING;
        if (level.compareTo(level2) >= 0) {
            message(level2, this.tag + ' ' + str + ' ' + j.j1(objArr, " ", 100, 54), th2);
        }
    }

    @Override // com.samsung.android.gtscell.log.GLogger
    public void error(String str, Object... objArr) {
        k.n(str, "msg");
        k.n(objArr, "obj");
        GLogger.Level level = this.debugLevel.getLevel();
        GLogger.Level level2 = GLogger.Level.ERROR;
        if (level.compareTo(level2) >= 0) {
            message(level2, this.tag + ' ' + str + ' ' + j.j1(objArr, " ", 100, 54), null);
        }
    }

    @Override // com.samsung.android.gtscell.log.GLogger
    public void warning(String str, Object... objArr) {
        k.n(str, "msg");
        k.n(objArr, "obj");
        GLogger.Level level = this.debugLevel.getLevel();
        GLogger.Level level2 = GLogger.Level.WARNING;
        if (level.compareTo(level2) >= 0) {
            message(level2, this.tag + ' ' + str + ' ' + j.j1(objArr, " ", 100, 54), null);
        }
    }
}

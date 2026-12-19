package com.android.systemui.log;

import android.support.v4.media.e;
import gi.k;
import kotlin.jvm.internal.f;
import um.c;

/* JADX INFO: loaded from: classes.dex */
public final class LogMessageImpl implements LogMessage {
    public static final Factory Factory = new Factory(null);
    private boolean bool1;
    private boolean bool2;
    private boolean bool3;
    private boolean bool4;
    private boolean bool5;
    private double double1;
    private Throwable exception;
    private int int1;
    private int int2;
    private LogLevel level;
    private long long1;
    private long long2;
    private c messagePrinter;
    private String str1;
    private String str2;
    private String str3;
    private String tag;
    private Character tagSeparator;
    private long threadId;
    private long timestamp;

    public static final class Factory {
        private Factory() {
        }

        public /* synthetic */ Factory(f fVar) {
            this();
        }

        public final LogMessageImpl create() {
            return new LogMessageImpl(LogLevel.DEBUG, "UnknownTag", 0L, LogMessageImplKt.DEFAULT_PRINTER, null, null, null, null, 0, 0, 0L, 0L, 0.0d, false, false, false, false, false, 0L, null);
        }
    }

    public LogMessageImpl(LogLevel logLevel, String str, long j10, c cVar, Throwable th2, String str2, String str3, String str4, int i6, int i10, long j11, long j12, double d3, boolean z2, boolean z3, boolean z9, boolean z10, boolean z11, long j13, Character ch2) {
        k.m(logLevel, "level");
        k.m(str, "tag");
        k.m(cVar, "messagePrinter");
        this.level = logLevel;
        this.tag = str;
        this.timestamp = j10;
        this.messagePrinter = cVar;
        this.exception = th2;
        this.str1 = str2;
        this.str2 = str3;
        this.str3 = str4;
        this.int1 = i6;
        this.int2 = i10;
        this.long1 = j11;
        this.long2 = j12;
        this.double1 = d3;
        this.bool1 = z2;
        this.bool2 = z3;
        this.bool3 = z9;
        this.bool4 = z10;
        this.bool5 = z11;
        this.threadId = j13;
        this.tagSeparator = ch2;
    }

    public static /* synthetic */ void reset$default(LogMessageImpl logMessageImpl, String str, LogLevel logLevel, long j10, c cVar, Throwable th2, int i6, Object obj) {
        if ((i6 & 16) != 0) {
            th2 = null;
        }
        logMessageImpl.reset(str, logLevel, j10, cVar, th2);
    }

    public final LogLevel component1() {
        return getLevel();
    }

    public final int component10() {
        return getInt2();
    }

    public final long component11() {
        return getLong1();
    }

    public final long component12() {
        return getLong2();
    }

    public final double component13() {
        return getDouble1();
    }

    public final boolean component14() {
        return getBool1();
    }

    public final boolean component15() {
        return getBool2();
    }

    public final boolean component16() {
        return getBool3();
    }

    public final boolean component17() {
        return getBool4();
    }

    public final boolean component18() {
        return getBool5();
    }

    public final long component19() {
        return getThreadId();
    }

    public final String component2() {
        return getTag();
    }

    public final Character component20() {
        return getTagSeparator();
    }

    public final long component3() {
        return getTimestamp();
    }

    public final c component4() {
        return getMessagePrinter();
    }

    public final Throwable component5() {
        return getException();
    }

    public final String component6() {
        return getStr1();
    }

    public final String component7() {
        return getStr2();
    }

    public final String component8() {
        return getStr3();
    }

    public final int component9() {
        return getInt1();
    }

    public final LogMessageImpl copy(LogLevel logLevel, String str, long j10, c cVar, Throwable th2, String str2, String str3, String str4, int i6, int i10, long j11, long j12, double d3, boolean z2, boolean z3, boolean z9, boolean z10, boolean z11, long j13, Character ch2) {
        k.m(logLevel, "level");
        k.m(str, "tag");
        k.m(cVar, "messagePrinter");
        return new LogMessageImpl(logLevel, str, j10, cVar, th2, str2, str3, str4, i6, i10, j11, j12, d3, z2, z3, z9, z10, z11, j13, ch2);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof LogMessageImpl)) {
            return false;
        }
        LogMessageImpl logMessageImpl = (LogMessageImpl) obj;
        return getLevel() == logMessageImpl.getLevel() && k.d(getTag(), logMessageImpl.getTag()) && getTimestamp() == logMessageImpl.getTimestamp() && k.d(getMessagePrinter(), logMessageImpl.getMessagePrinter()) && k.d(getException(), logMessageImpl.getException()) && k.d(getStr1(), logMessageImpl.getStr1()) && k.d(getStr2(), logMessageImpl.getStr2()) && k.d(getStr3(), logMessageImpl.getStr3()) && getInt1() == logMessageImpl.getInt1() && getInt2() == logMessageImpl.getInt2() && getLong1() == logMessageImpl.getLong1() && getLong2() == logMessageImpl.getLong2() && Double.compare(getDouble1(), logMessageImpl.getDouble1()) == 0 && getBool1() == logMessageImpl.getBool1() && getBool2() == logMessageImpl.getBool2() && getBool3() == logMessageImpl.getBool3() && getBool4() == logMessageImpl.getBool4() && getBool5() == logMessageImpl.getBool5() && getThreadId() == logMessageImpl.getThreadId() && k.d(getTagSeparator(), logMessageImpl.getTagSeparator());
    }

    @Override // com.android.systemui.log.LogMessage
    public boolean getBool1() {
        return this.bool1;
    }

    @Override // com.android.systemui.log.LogMessage
    public boolean getBool2() {
        return this.bool2;
    }

    @Override // com.android.systemui.log.LogMessage
    public boolean getBool3() {
        return this.bool3;
    }

    @Override // com.android.systemui.log.LogMessage
    public boolean getBool4() {
        return this.bool4;
    }

    @Override // com.android.systemui.log.LogMessage
    public boolean getBool5() {
        return this.bool5;
    }

    @Override // com.android.systemui.log.LogMessage
    public double getDouble1() {
        return this.double1;
    }

    @Override // com.android.systemui.log.LogMessage
    public Throwable getException() {
        return this.exception;
    }

    @Override // com.android.systemui.log.LogMessage
    public int getInt1() {
        return this.int1;
    }

    @Override // com.android.systemui.log.LogMessage
    public int getInt2() {
        return this.int2;
    }

    @Override // com.android.systemui.log.LogMessage
    public LogLevel getLevel() {
        return this.level;
    }

    @Override // com.android.systemui.log.LogMessage
    public long getLong1() {
        return this.long1;
    }

    @Override // com.android.systemui.log.LogMessage
    public long getLong2() {
        return this.long2;
    }

    @Override // com.android.systemui.log.LogMessage
    public c getMessagePrinter() {
        return this.messagePrinter;
    }

    @Override // com.android.systemui.log.LogMessage
    public String getStr1() {
        return this.str1;
    }

    @Override // com.android.systemui.log.LogMessage
    public String getStr2() {
        return this.str2;
    }

    @Override // com.android.systemui.log.LogMessage
    public String getStr3() {
        return this.str3;
    }

    @Override // com.android.systemui.log.LogMessage
    public String getTag() {
        return this.tag;
    }

    @Override // com.android.systemui.log.LogMessage
    public Character getTagSeparator() {
        return this.tagSeparator;
    }

    @Override // com.android.systemui.log.LogMessage
    public long getThreadId() {
        return this.threadId;
    }

    @Override // com.android.systemui.log.LogMessage
    public long getTimestamp() {
        return this.timestamp;
    }

    public int hashCode() {
        int iHashCode = (Double.hashCode(getDouble1()) + ((Long.hashCode(getLong2()) + ((Long.hashCode(getLong1()) + ((Integer.hashCode(getInt2()) + ((Integer.hashCode(getInt1()) + ((((((((((getMessagePrinter().hashCode() + ((Long.hashCode(getTimestamp()) + ((getTag().hashCode() + (getLevel().hashCode() * 31)) * 31)) * 31)) * 31) + (getException() == null ? 0 : getException().hashCode())) * 31) + (getStr1() == null ? 0 : getStr1().hashCode())) * 31) + (getStr2() == null ? 0 : getStr2().hashCode())) * 31) + (getStr3() == null ? 0 : getStr3().hashCode())) * 31)) * 31)) * 31)) * 31)) * 31)) * 31;
        boolean bool1 = getBool1();
        int i6 = bool1;
        if (bool1) {
            i6 = 1;
        }
        int i10 = (iHashCode + i6) * 31;
        boolean bool2 = getBool2();
        int i11 = bool2;
        if (bool2) {
            i11 = 1;
        }
        int i12 = (i10 + i11) * 31;
        boolean bool3 = getBool3();
        int i13 = bool3;
        if (bool3) {
            i13 = 1;
        }
        int i14 = (i12 + i13) * 31;
        boolean bool4 = getBool4();
        int i15 = bool4;
        if (bool4) {
            i15 = 1;
        }
        int i16 = (i14 + i15) * 31;
        boolean bool5 = getBool5();
        return ((Long.hashCode(getThreadId()) + ((i16 + (bool5 ? 1 : bool5)) * 31)) * 31) + (getTagSeparator() != null ? getTagSeparator().hashCode() : 0);
    }

    public final void reset(String str, LogLevel logLevel, long j10, c cVar, Throwable th2) {
        k.m(str, "tag");
        k.m(logLevel, "level");
        k.m(cVar, "renderer");
        setLevel(logLevel);
        setTag(str);
        setTimestamp(j10);
        setMessagePrinter(cVar);
        setException(th2);
        setStr1(null);
        setStr2(null);
        setStr3(null);
        setInt1(0);
        setInt2(0);
        setLong1(0L);
        setLong2(0L);
        setDouble1(0.0d);
        setBool1(false);
        setBool2(false);
        setBool3(false);
        setBool4(false);
        setBool5(false);
        setThreadId(0L);
        setTagSeparator(null);
    }

    @Override // com.android.systemui.log.LogMessage
    public void setBool1(boolean z2) {
        this.bool1 = z2;
    }

    @Override // com.android.systemui.log.LogMessage
    public void setBool2(boolean z2) {
        this.bool2 = z2;
    }

    @Override // com.android.systemui.log.LogMessage
    public void setBool3(boolean z2) {
        this.bool3 = z2;
    }

    @Override // com.android.systemui.log.LogMessage
    public void setBool4(boolean z2) {
        this.bool4 = z2;
    }

    @Override // com.android.systemui.log.LogMessage
    public void setBool5(boolean z2) {
        this.bool5 = z2;
    }

    @Override // com.android.systemui.log.LogMessage
    public void setDouble1(double d3) {
        this.double1 = d3;
    }

    public void setException(Throwable th2) {
        this.exception = th2;
    }

    @Override // com.android.systemui.log.LogMessage
    public void setInt1(int i6) {
        this.int1 = i6;
    }

    @Override // com.android.systemui.log.LogMessage
    public void setInt2(int i6) {
        this.int2 = i6;
    }

    public void setLevel(LogLevel logLevel) {
        k.m(logLevel, "<set-?>");
        this.level = logLevel;
    }

    @Override // com.android.systemui.log.LogMessage
    public void setLong1(long j10) {
        this.long1 = j10;
    }

    @Override // com.android.systemui.log.LogMessage
    public void setLong2(long j10) {
        this.long2 = j10;
    }

    public void setMessagePrinter(c cVar) {
        k.m(cVar, "<set-?>");
        this.messagePrinter = cVar;
    }

    @Override // com.android.systemui.log.LogMessage
    public void setStr1(String str) {
        this.str1 = str;
    }

    @Override // com.android.systemui.log.LogMessage
    public void setStr2(String str) {
        this.str2 = str;
    }

    @Override // com.android.systemui.log.LogMessage
    public void setStr3(String str) {
        this.str3 = str;
    }

    public void setTag(String str) {
        k.m(str, "<set-?>");
        this.tag = str;
    }

    @Override // com.android.systemui.log.LogMessage
    public void setTagSeparator(Character ch2) {
        this.tagSeparator = ch2;
    }

    @Override // com.android.systemui.log.LogMessage
    public void setThreadId(long j10) {
        this.threadId = j10;
    }

    public void setTimestamp(long j10) {
        this.timestamp = j10;
    }

    public String toString() {
        LogLevel level = getLevel();
        String tag = getTag();
        long timestamp = getTimestamp();
        c messagePrinter = getMessagePrinter();
        Throwable exception = getException();
        String str1 = getStr1();
        String str2 = getStr2();
        String str3 = getStr3();
        int int1 = getInt1();
        int int2 = getInt2();
        long long1 = getLong1();
        long long2 = getLong2();
        double double1 = getDouble1();
        boolean bool1 = getBool1();
        boolean bool2 = getBool2();
        boolean bool3 = getBool3();
        boolean bool4 = getBool4();
        boolean bool5 = getBool5();
        long threadId = getThreadId();
        Character tagSeparator = getTagSeparator();
        StringBuilder sb2 = new StringBuilder("LogMessageImpl(level=");
        sb2.append(level);
        sb2.append(", tag=");
        sb2.append(tag);
        sb2.append(", timestamp=");
        sb2.append(timestamp);
        sb2.append(", messagePrinter=");
        sb2.append(messagePrinter);
        sb2.append(", exception=");
        sb2.append(exception);
        sb2.append(", str1=");
        sb2.append(str1);
        e.A(sb2, ", str2=", str2, ", str3=", str3);
        sb2.append(", int1=");
        sb2.append(int1);
        sb2.append(", int2=");
        sb2.append(int2);
        sb2.append(", long1=");
        sb2.append(long1);
        sb2.append(", long2=");
        sb2.append(long2);
        sb2.append(", double1=");
        sb2.append(double1);
        sb2.append(", bool1=");
        i4.e.v(sb2, bool1, ", bool2=", bool2, ", bool3=");
        i4.e.v(sb2, bool3, ", bool4=", bool4, ", bool5=");
        sb2.append(bool5);
        sb2.append(", threadId=");
        sb2.append(threadId);
        sb2.append(", tagSeparator=");
        sb2.append(tagSeparator);
        sb2.append(")");
        return sb2.toString();
    }
}

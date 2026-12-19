package com.android.systemui.log;

import android.os.Trace;
import android.util.Log;
import com.android.systemui.common.buffer.RingBuffer;
import com.android.systemui.flags.FlagManager;
import java.io.PrintWriter;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.BlockingQueue;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.k;
import mm.n;
import um.a;
import um.c;

/* JADX INFO: loaded from: classes.dex */
public class LogBuffer {
    private final RingBuffer<LogMessageImpl> buffer;
    private final BlockingQueue<LogMessage> echoMessageQueue;
    private boolean frozen;
    private final LogcatEchoTracker logcatEchoTracker;
    private final int maxSize;
    private final String name;
    private final boolean systrace;

    /* JADX INFO: renamed from: com.android.systemui.log.LogBuffer$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements a {
        public AnonymousClass1() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m53invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m53invoke() {
            while (true) {
                try {
                    LogBuffer logBuffer = LogBuffer.this;
                    Object objTake = logBuffer.echoMessageQueue.take();
                    gi.k.l(objTake, "echoMessageQueue.take()");
                    logBuffer.echoToDesiredEndpoints((LogMessage) objTake);
                } catch (InterruptedException unused) {
                    Thread.currentThread().interrupt();
                    return;
                }
            }
        }
    }

    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[LogLevel.values().length];
            try {
                iArr[LogLevel.VERBOSE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[LogLevel.DEBUG.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[LogLevel.INFO.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[LogLevel.WARNING.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr[LogLevel.ERROR.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr[LogLevel.WTF.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX INFO: renamed from: com.android.systemui.log.LogBuffer$freeze$2, reason: invalid class name */
    public static final class AnonymousClass2 extends k implements c {
        public static final AnonymousClass2 INSTANCE = new AnonymousClass2();

        public AnonymousClass2() {
            super(1);
        }

        @Override // um.c
        public final String invoke(LogMessage logMessage) {
            gi.k.m(logMessage, "$this$log");
            return com.honeyspace.ui.common.parser.a.j(logMessage.getStr1(), " frozen");
        }
    }

    /* JADX INFO: renamed from: com.android.systemui.log.LogBuffer$log$2, reason: invalid class name and case insensitive filesystem */
    public static final class C01162 extends k implements c {
        public static final C01162 INSTANCE = new C01162();

        public C01162() {
            super(1);
        }

        @Override // um.c
        public final String invoke(LogMessage logMessage) {
            gi.k.m(logMessage, "$this$log");
            String str1 = logMessage.getStr1();
            gi.k.j(str1);
            return str1;
        }
    }

    /* JADX INFO: renamed from: com.android.systemui.log.LogBuffer$unfreeze$2, reason: invalid class name and case insensitive filesystem */
    public static final class C01172 extends k implements c {
        public static final C01172 INSTANCE = new C01172();

        public C01172() {
            super(1);
        }

        @Override // um.c
        public final String invoke(LogMessage logMessage) {
            gi.k.m(logMessage, "$this$log");
            return com.honeyspace.ui.common.parser.a.j(logMessage.getStr1(), " unfrozen");
        }
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public LogBuffer(String str, int i6, LogcatEchoTracker logcatEchoTracker) {
        this(str, i6, logcatEchoTracker, false, 8, null);
        gi.k.m(str, FlagManager.EXTRA_NAME);
        gi.k.m(logcatEchoTracker, "logcatEchoTracker");
    }

    private final void dumpMessage(LogMessage logMessage, PrintWriter printWriter) {
        printWriter.print(LogMessageKt.getDATE_FORMAT().format(Long.valueOf(logMessage.getTimestamp())));
        printWriter.print(" ");
        printWriter.print(logMessage.getLevel().getShortString());
        printWriter.print(" ");
        printWriter.print(logMessage.getTag());
        printWriter.print(": ");
    }

    private final void echo(LogMessage logMessage, boolean z2, boolean z3) {
        if (z2 || z3) {
            String str = (String) logMessage.getMessagePrinter().invoke(logMessage);
            if (z3) {
                echoToSystrace(logMessage, str);
            }
            if (z2) {
                echoToLogcat(logMessage, str);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void echoToDesiredEndpoints(LogMessage logMessage) {
        echo(logMessage, this.logcatEchoTracker.isBufferLoggable(this.name, logMessage.getLevel()) || this.logcatEchoTracker.isTagLoggable(logMessage.getTag(), logMessage.getLevel()), this.systrace);
    }

    private final void echoToLogcat(LogMessage logMessage, String str) {
        switch (WhenMappings.$EnumSwitchMapping$0[logMessage.getLevel().ordinal()]) {
            case 1:
                Log.v(logMessage.getTag(), str, logMessage.getException());
                break;
            case 2:
                Log.d(logMessage.getTag(), str, logMessage.getException());
                break;
            case 3:
                Log.i(logMessage.getTag(), str, logMessage.getException());
                break;
            case 4:
                Log.w(logMessage.getTag(), str, logMessage.getException());
                break;
            case 5:
                Log.e(logMessage.getTag(), str, logMessage.getException());
                break;
            case 6:
                Log.wtf(logMessage.getTag(), str, logMessage.getException());
                break;
        }
    }

    private final void echoToSystrace(LogMessage logMessage, String str) {
        if (Trace.isTagEnabled(4096L)) {
            String str2 = this.name;
            String shortString = logMessage.getLevel().getShortString();
            String tag = logMessage.getTag();
            StringBuilder sb2 = new StringBuilder();
            sb2.append(str2);
            sb2.append(" - ");
            sb2.append(shortString);
            sb2.append(" ");
            sb2.append(tag);
            Trace.instantForTrack(4096L, "UI Events", com.honeyspace.ui.common.parser.a.m(sb2, ": ", str));
        }
    }

    private final boolean getMutable() {
        return !this.frozen && this.maxSize > 0;
    }

    public static /* synthetic */ void log$default(LogBuffer logBuffer, String str, LogLevel logLevel, c cVar, c cVar2, Throwable th2, int i6, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: log");
        }
        if ((i6 & 16) != 0) {
            th2 = null;
        }
        gi.k.m(str, "tag");
        gi.k.m(logLevel, "level");
        gi.k.m(cVar, "messageInitializer");
        gi.k.m(cVar2, "messagePrinter");
        LogMessage logMessageObtain = logBuffer.obtain(str, logLevel, cVar2, th2);
        cVar.invoke(logMessageObtain);
        logBuffer.commit(logMessageObtain);
    }

    public static /* synthetic */ LogMessage obtain$default(LogBuffer logBuffer, String str, LogLevel logLevel, c cVar, Throwable th2, int i6, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: obtain");
        }
        if ((i6 & 8) != 0) {
            th2 = null;
        }
        return logBuffer.obtain(str, logLevel, cVar, th2);
    }

    public final synchronized void commit(LogMessage logMessage) {
        gi.k.m(logMessage, "message");
        if (getMutable()) {
            BlockingQueue<LogMessage> blockingQueue = this.echoMessageQueue;
            if (blockingQueue == null || blockingQueue.remainingCapacity() <= 0) {
                echoToDesiredEndpoints(logMessage);
            } else {
                try {
                    this.echoMessageQueue.put(logMessage);
                } catch (InterruptedException unused) {
                    echoToDesiredEndpoints(logMessage);
                }
            }
        }
    }

    public final synchronized void dump(PrintWriter printWriter, int i6) {
        gi.k.m(printWriter, "pw");
        int iMax = 0;
        if (i6 > 0) {
            iMax = Math.max(0, this.buffer.getSize() - i6);
        }
        int size = this.buffer.getSize();
        while (iMax < size) {
            this.buffer.get(iMax).dump(printWriter);
            iMax++;
        }
    }

    public final synchronized void freeze() {
        if (!this.frozen) {
            LogMessage logMessageObtain = obtain("LogBuffer", LogLevel.DEBUG, AnonymousClass2.INSTANCE, null);
            logMessageObtain.setStr1(this.name);
            commit(logMessageObtain);
            this.frozen = true;
        }
    }

    public final boolean getFrozen() {
        return this.frozen;
    }

    public final void log(String str, LogLevel logLevel, String str2) {
        gi.k.m(str, "tag");
        gi.k.m(logLevel, "level");
        gi.k.m(str2, "message");
        log$default(this, str, logLevel, str2, null, 8, null);
    }

    public final synchronized LogMessage obtain(String str, LogLevel logLevel, c cVar, Throwable th2) {
        gi.k.m(str, "tag");
        gi.k.m(logLevel, "level");
        gi.k.m(cVar, "messagePrinter");
        if (!getMutable()) {
            return LogBufferKt.FROZEN_MESSAGE;
        }
        LogMessageImpl logMessageImplAdvance = this.buffer.advance();
        logMessageImplAdvance.reset(str, logLevel, System.currentTimeMillis(), cVar, th2);
        return logMessageImplAdvance;
    }

    public final synchronized void unfreeze() {
        if (this.frozen) {
            this.frozen = false;
            LogMessage logMessageObtain = obtain("LogBuffer", LogLevel.DEBUG, C01172.INSTANCE, null);
            logMessageObtain.setStr1(this.name);
            commit(logMessageObtain);
        }
    }

    public LogBuffer(String str, int i6, LogcatEchoTracker logcatEchoTracker, boolean z2) {
        gi.k.m(str, FlagManager.EXTRA_NAME);
        gi.k.m(logcatEchoTracker, "logcatEchoTracker");
        this.name = str;
        this.maxSize = i6;
        this.logcatEchoTracker = logcatEchoTracker;
        this.systrace = z2;
        this.buffer = new RingBuffer<>(i6, LogBuffer$buffer$1.INSTANCE);
        ArrayBlockingQueue arrayBlockingQueue = logcatEchoTracker.getLogInBackgroundThread() ? new ArrayBlockingQueue(10) : null;
        this.echoMessageQueue = arrayBlockingQueue;
        if (!logcatEchoTracker.getLogInBackgroundThread() || arrayBlockingQueue == null) {
            return;
        }
        uh.a.h0(true, false, "LogBuffer-".concat(str), 5, new AnonymousClass1(), 6);
    }

    public final void log(String str, LogLevel logLevel, c cVar, c cVar2, Throwable th2) {
        gi.k.m(str, "tag");
        gi.k.m(logLevel, "level");
        gi.k.m(cVar, "messageInitializer");
        gi.k.m(cVar2, "messagePrinter");
        LogMessage logMessageObtain = obtain(str, logLevel, cVar2, th2);
        cVar.invoke(logMessageObtain);
        commit(logMessageObtain);
    }

    public final void log(String str, LogLevel logLevel, String str2, Throwable th2) {
        gi.k.m(str, "tag");
        gi.k.m(logLevel, "level");
        gi.k.m(str2, "message");
        LogMessage logMessageObtain = obtain(str, logLevel, C01162.INSTANCE, th2);
        logMessageObtain.setStr1(str2);
        commit(logMessageObtain);
    }

    public static /* synthetic */ void log$default(LogBuffer logBuffer, String str, LogLevel logLevel, String str2, Throwable th2, int i6, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: log");
        }
        if ((i6 & 8) != 0) {
            th2 = null;
        }
        logBuffer.log(str, logLevel, str2, th2);
    }

    public final void log(String str, LogLevel logLevel, c cVar, c cVar2) {
        gi.k.m(str, "tag");
        gi.k.m(logLevel, "level");
        gi.k.m(cVar, "messageInitializer");
        gi.k.m(cVar2, "messagePrinter");
        LogMessage logMessageObtain = obtain(str, logLevel, cVar2, null);
        cVar.invoke(logMessageObtain);
        commit(logMessageObtain);
    }

    public /* synthetic */ LogBuffer(String str, int i6, LogcatEchoTracker logcatEchoTracker, boolean z2, int i10, f fVar) {
        this(str, i6, logcatEchoTracker, (i10 & 8) != 0 ? true : z2);
    }
}

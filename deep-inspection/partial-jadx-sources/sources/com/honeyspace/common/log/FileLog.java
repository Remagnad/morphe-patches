package com.honeyspace.common.log;

import android.content.Context;
import android.util.Log;
import com.android.systemui.shared.system.QuickStepContract;
import gi.k;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.Writer;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.v;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class FileLog {
    private static final String FILE_NAME_PREFIX = "log-";
    private static final int LOG_DAYS = 7;
    private static final int MAX_LOG_FILE_SIZE = 8388608;
    public static final FileLog INSTANCE = new FileLog();
    private static final SimpleDateFormat DATE_FORMAT = new SimpleDateFormat("MM-dd HH:mm:ss.SSS");

    /* JADX INFO: renamed from: com.honeyspace.common.log.FileLog$infoLog$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.common.log.FileLog", f = "FileLog.kt", i = {0}, l = {48}, m = "infoLog", n = {"msg"}, s = {"L$0"})
    public static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FileLog.this.infoLog(null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.common.log.FileLog$infoLog$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.common.log.FileLog$infoLog$2", f = "FileLog.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements e {
        final /* synthetic */ v $append;
        final /* synthetic */ File $logFile;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(File file, v vVar, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$logFile = file;
            this.$append = vVar;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$logFile, this.$append, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            return new FileWriter(this.$logFile, this.$append.f16615e);
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super FileWriter> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    private FileLog() {
    }

    private final void dumpFile(Context context, PrintWriter printWriter, String str) throws Throwable {
        BufferedReader bufferedReader;
        Exception e3;
        File file = new File(context.getApplicationContext().getFilesDir(), str);
        if (!file.exists()) {
            return;
        }
        BufferedReader bufferedReader2 = null;
        try {
            try {
                try {
                    bufferedReader = new BufferedReader(new FileReader(file));
                    try {
                        printWriter.println();
                        printWriter.println("--- logfile: " + str + " ---");
                        while (true) {
                            String line = bufferedReader.readLine();
                            if (line == null) {
                                break;
                            } else {
                                printWriter.println(line);
                            }
                        }
                        bufferedReader.close();
                    } catch (Exception e10) {
                        e3 = e10;
                        Log.e("FileLog", "Error occurred while dumpFile", e3);
                        if (bufferedReader == null) {
                        } else {
                            bufferedReader.close();
                        }
                    }
                } catch (IOException e11) {
                    Log.e("FileLog", "Error occurred while close reader", e11);
                }
            } catch (Exception e12) {
                bufferedReader = null;
                e3 = e12;
            } catch (Throwable th2) {
                th = th2;
                if (0 != 0) {
                    try {
                        bufferedReader2.close();
                    } catch (IOException e13) {
                        Log.e("FileLog", "Error occurred while close reader", e13);
                    }
                }
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
        }
    }

    public static /* synthetic */ Object infoLog$default(FileLog fileLog, Context context, String str, CoroutineDispatcher coroutineDispatcher, Continuation continuation, int i6, Object obj) {
        if ((i6 & 4) != 0) {
            coroutineDispatcher = Dispatchers.getIO();
        }
        return fileLog.infoLog(context, str, coroutineDispatcher, continuation);
    }

    public final void flush(Context context, PrintWriter printWriter) throws Throwable {
        k.m(context, "context");
        k.m(printWriter, "writer");
        for (int i6 = 0; i6 < 7; i6++) {
            try {
                dumpFile(context, printWriter, FILE_NAME_PREFIX + i6);
            } catch (Exception e3) {
                Log.e("FileLog", "Error occurred while flush", e3);
                return;
            }
        }
    }

    public final SimpleDateFormat getDATE_FORMAT() {
        return DATE_FORMAT;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object infoLog(Context context, String str, CoroutineDispatcher coroutineDispatcher, Continuation<? super n> continuation) {
        AnonymousClass1 anonymousClass1;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            int i6 = anonymousClass1.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label = i6 - Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(continuation);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(continuation);
        }
        Object objWithContext = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = anonymousClass1.label;
        try {
            if (i10 == 0) {
                uh.a.l0(objWithContext);
                Calendar calendar = Calendar.getInstance();
                String strL = android.support.v4.media.e.l(FILE_NAME_PREFIX, calendar.get(6) % 7);
                v vVar = new v();
                File file = new File(context.getApplicationContext().getFilesDir(), strL);
                if (file.exists()) {
                    Calendar calendar2 = Calendar.getInstance();
                    calendar2.setTimeInMillis(file.lastModified());
                    calendar2.add(10, 36);
                    vVar.f16615e = calendar.before(calendar2) && file.length() < QuickStepContract.SYSUI_STATE_BUBBLES_MANAGE_MENU_EXPANDED;
                }
                AnonymousClass2 anonymousClass2 = new AnonymousClass2(file, vVar, null);
                anonymousClass1.L$0 = str;
                anonymousClass1.label = 1;
                objWithContext = BuildersKt.withContext(coroutineDispatcher, anonymousClass2, anonymousClass1);
                if (objWithContext == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                str = (String) anonymousClass1.L$0;
                uh.a.l0(objWithContext);
            }
            PrintWriter printWriter = new PrintWriter((Writer) objWithContext);
            printWriter.println(str);
            printWriter.flush();
            printWriter.close();
        } catch (Exception e3) {
            Log.e("FileLog", "Error writing logs to file", e3);
        }
        return n.f17980a;
    }
}

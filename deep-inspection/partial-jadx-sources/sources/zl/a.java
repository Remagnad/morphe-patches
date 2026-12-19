package zl;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.support.v4.media.u;
import android.text.TextUtils;
import android.util.Log;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LoggingConstants;
import com.samsung.context.sdk.samsunganalytics.internal.util.Debug;
import h0.e;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.PrintStream;
import w8.h0;
import xn.s;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements Thread.UncaughtExceptionHandler {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f26441b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Context f26442c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Thread.UncaughtExceptionHandler f26443d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final e f26444e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public u f26445f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String[] f26440a = {"logcat -b events -v threadtime -v printable -v uid -d *:v", "cat /proc/meminfo", "df"};

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f26446g = false;

    public a(Context context, Thread.UncaughtExceptionHandler uncaughtExceptionHandler, e eVar) {
        char c3 = 0;
        this.f26442c = context;
        this.f26443d = uncaughtExceptionHandler;
        this.f26444e = eVar;
        String strM = com.honeyspace.ui.common.parser.a.m(new StringBuilder(), context.getApplicationInfo().dataDir, "/exception/");
        this.f26441b = strM;
        s.m("Diagmon Logger Init");
        s.m("CRASH_LOG_PATH : " + strM + "diagmon.log");
        s.m("EVENT_LOG_PATH : " + strM + "diagmon_event.log");
        s.m("THREAD_STACK_LOG_PATH : " + strM + "diagmon_thread.log");
        s.m("MEMORY_LOG_PATH : " + strM + "diagmon_memory.log");
        s.m("STORAGE_LOG_PATH : " + strM + "diagmon_storage.log");
        try {
            c3 = context.getPackageManager().getPackageInfo("com.sec.android.diagmonagent", 0).versionCode < 600000000 ? (char) 1 : (char) 2;
        } catch (PackageManager.NameNotFoundException unused) {
        }
        if (c3 == 1) {
            u uVar = new u(context, 2);
            uVar.f627d = "fatal exception";
            this.f26445f = uVar;
        } else {
            if (c3 != 2) {
                return;
            }
            u uVar2 = new u(context, 2);
            uVar2.f624a = strM;
            uVar2.f627d = "fatal exception";
            this.f26445f = uVar2;
        }
    }

    public static String b() {
        StringBuilder sb2 = new StringBuilder();
        for (Thread thread : Thread.getAllStackTraces().keySet()) {
            StackTraceElement[] stackTrace = thread.getStackTrace();
            if (stackTrace.length < 1) {
                s.m("no StackTraceElement");
            } else {
                sb2.append("Thread ID : ");
                sb2.append(thread.getId());
                sb2.append(", Thread's name : ");
                sb2.append(thread.getName());
                sb2.append(ParserConstants.NEW_LINE);
                for (StackTraceElement stackTraceElement : stackTrace) {
                    sb2.append("\t at ");
                    sb2.append(stackTraceElement.toString());
                    sb2.append(ParserConstants.NEW_LINE);
                }
                sb2.append(ParserConstants.NEW_LINE);
            }
        }
        String string = sb2.toString();
        return TextUtils.isEmpty(string) ? "No data" : string;
    }

    public static String c(Context context, String str) {
        PackageInfo packageInfoR = k9.a.R(context);
        if (packageInfoR == null) {
            return "";
        }
        StringBuilder sb2 = new StringBuilder(com.honeyspace.ui.common.parser.a.m(new StringBuilder("=========================================\nService version   : "), packageInfoR.versionName, "\nDiagMonSA SDK version : 6.05.062\n=========================================\n"));
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(Runtime.getRuntime().exec(str).getInputStream()));
            while (true) {
                String line = bufferedReader.readLine();
                if (line == null) {
                    break;
                }
                sb2.append(line);
                sb2.append(ParserConstants.NEW_LINE);
            }
        } catch (IOException unused) {
            s.o("IOException occurred during getCrashLog");
        }
        return sb2.toString();
    }

    public static File d(String str, String str2) {
        File file = new File(str);
        if (!file.exists()) {
            file.mkdirs();
        }
        if (!file.isDirectory()) {
            return null;
        }
        File file2 = new File(com.honeyspace.ui.common.parser.a.k(str, "/", str2));
        try {
            file2.createNewFile();
            return file2;
        } catch (IOException e3) {
            Debug.LogENG(e3.getLocalizedMessage());
            return file2;
        }
    }

    public final void a() {
        u uVar = this.f26445f;
        b.Q();
        oc.a.t().o(new h0(b.f26447a, b.f26448b, uVar));
        s.m("[Falcon_DiagMonSDK][3][" + LoggingConstants.VALUE_A + "]");
    }

    public final void e(File file, Throwable th2, String str) {
        if (file == null || !file.exists() || th2 == null) {
            s.m("Failed to write log into file");
            return;
        }
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file, this.f26446g);
            try {
                PrintStream printStream = new PrintStream((OutputStream) fileOutputStream, true, "UTF-8");
                try {
                    this.f26446g = true;
                    if (TextUtils.isEmpty(str)) {
                        th2.printStackTrace(printStream);
                    } else {
                        printStream.println(str);
                    }
                    printStream.close();
                    fileOutputStream.close();
                } catch (Throwable th3) {
                    try {
                        printStream.close();
                    } catch (Throwable th4) {
                        th3.addSuppressed(th4);
                    }
                    throw th3;
                }
            } catch (Throwable th5) {
                try {
                    fileOutputStream.close();
                } catch (Throwable th6) {
                    th5.addSuppressed(th6);
                }
                throw th5;
            }
        } catch (IOException e3) {
            s.o("IOException occurred during writeLogFile");
            s.o(e3.getMessage());
        } catch (OutOfMemoryError e10) {
            s.o("OutOfMemoryError Exception occurred during writeLogFile");
            s.o(e10.getMessage());
        }
    }

    public final void f() {
        File file = new File(this.f26441b);
        if (!file.exists()) {
            s.m("The directory doesn't exist.");
            return;
        }
        File[] fileArrListFiles = file.listFiles();
        if (fileArrListFiles != null) {
            for (File file2 : fileArrListFiles) {
                if (file2.isDirectory()) {
                    f();
                } else {
                    file2.delete();
                }
            }
        }
    }

    public final void g() {
        File file = new File(this.f26441b);
        File[] fileArrListFiles = file.listFiles();
        if (!file.exists()) {
            s.m("The directory doesn't exist.");
            return;
        }
        for (File file2 : fileArrListFiles) {
            StringBuilder sbT = android.support.v4.media.e.t("[Falcon_DiagMonSDK][2][", LoggingConstants.VALUE_A, "]");
            sbT.append(file2.getName());
            s.m(sbT.toString());
        }
    }

    @Override // java.lang.Thread.UncaughtExceptionHandler
    public final void uncaughtException(Thread thread, Throwable th2) {
        String str = bm.a.f3905a;
        Log.d(str, "Agreement for ueHandler : " + this.f26444e.f());
        Log.d(str, "Agreement for ueHandler : " + this.f26444e.g());
        s.m("[Falcon_DiagMonSDK][0][" + LoggingConstants.VALUE_A + "]");
        try {
            try {
                if (this.f26444e.f() && !bm.a.b()) {
                    s.m("[Falcon_DiagMonSDK][1][" + LoggingConstants.VALUE_A + "]");
                    e eVar = this.f26444e;
                    s.N((Context) eVar.f12592c, (String) eVar.f12593d);
                    f();
                    e(d(this.f26441b, "diagmon.log"), th2, null);
                    e(d(this.f26441b, "diagmon_event.log"), th2, c(this.f26442c, this.f26440a[0]));
                    e(d(this.f26441b, "diagmon_thread.log"), th2, b());
                    e(d(this.f26441b, "diagmon_memory.log"), th2, c(this.f26442c, this.f26440a[1]));
                    e(d(this.f26441b, "diagmon_storage.log"), th2, c(this.f26442c, this.f26440a[2]));
                    if (bm.a.a(this.f26442c) == 1) {
                        this.f26445f.f624a = this.f26441b;
                    }
                    g();
                    a();
                    synchronized (this) {
                        try {
                            wait(3000L);
                        } catch (Exception unused) {
                        }
                    }
                }
            } catch (OutOfMemoryError e3) {
                s.o(e3.getMessage());
            }
            this.f26443d.uncaughtException(thread, th2);
        } catch (Throwable th3) {
            this.f26443d.uncaughtException(thread, th2);
            throw th3;
        }
    }
}

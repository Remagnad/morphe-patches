package s5;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageInstaller;
import android.content.pm.PackageManager;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;
import android.os.SystemClock;
import android.util.Log;
import com.honeyspace.transition.data.AppTransitionParams;
import com.sec.android.app.launcher.R;
import f3.j0;
import java.io.IOException;
import java.util.HashMap;
import java.util.Iterator;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import t5.e;
import t5.f;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public t5.a f22006a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public z5.b f22007b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f22008c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Object f22009d = new Object();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public a f22010e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Context f22011f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f22012g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final long f22013h;

    public b(Context context, boolean z2, boolean z3) {
        Context applicationContext;
        if (context == null) {
            throw new NullPointerException("null reference");
        }
        if (z2 && (applicationContext = context.getApplicationContext()) != null) {
            context = applicationContext;
        }
        this.f22011f = context;
        this.f22008c = false;
        this.f22013h = -1L;
        this.f22012g = z3;
    }

    public static j0 b(Context context) {
        float f10;
        String string;
        d dVar = new d(context, 0);
        SharedPreferences sharedPreferences = dVar.f22017b;
        boolean zA = dVar.a("gads:ad_id_app_context:enabled", false);
        if (sharedPreferences == null) {
            f10 = 0.0f;
        } else {
            try {
                f10 = sharedPreferences.getFloat("gads:ad_id_app_context:ping_ratio", 0.0f);
            } catch (Throwable th2) {
                Log.w("GmscoreFlag", "Error while reading from SharedPreferences ", th2);
                f10 = 0.0f;
            }
        }
        switch (dVar.f22016a) {
            case 0:
                if (sharedPreferences != null) {
                    try {
                        string = sharedPreferences.getString("gads:ad_id_use_shared_preference:experiment_id", "");
                    } catch (Throwable th3) {
                        Log.w("GmscoreFlag", "Error while reading from SharedPreferences ", th3);
                        string = "";
                    }
                    break;
                }
            default:
                string = "";
                break;
        }
        b bVar = new b(context, zA, dVar.a("gads:ad_id_use_persistent_service:enabled", false));
        try {
            long jElapsedRealtime = SystemClock.elapsedRealtime();
            bVar.f();
            j0 j0VarC = bVar.c();
            g(j0VarC, zA, f10, SystemClock.elapsedRealtime() - jElapsedRealtime, string, null);
            bVar.a();
            return j0VarC;
        } catch (Throwable th4) {
            try {
                g(null, zA, f10, -1L, string, th4);
                throw th4;
            } catch (Throwable th5) {
                bVar.a();
                throw th5;
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:119:0x01d5 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:124:0x01ef  */
    /* JADX WARN: Code duplicated, block: B:126:0x01ff A[EDGE_INSN: B:126:0x01ff->B:129:0x020f BREAK  A[LOOP:0: B:122:0x01e7->B:199:?]] */
    /* JADX WARN: Code duplicated, block: B:128:0x020e  */
    /* JADX WARN: Code duplicated, block: B:130:0x0211  */
    /* JADX WARN: Code duplicated, block: B:137:0x0221  */
    /* JADX WARN: Code duplicated, block: B:138:0x0224  */
    /* JADX WARN: Code duplicated, block: B:142:0x0239 A[Catch: all -> 0x0292, TryCatch #10 {all -> 0x0292, blocks: (B:140:0x0235, B:142:0x0239, B:143:0x023b, B:151:0x024b, B:152:0x024c, B:162:0x027b, B:163:0x0283, B:155:0x0258, B:156:0x0261, B:144:0x023c, B:146:0x0240, B:147:0x0247), top: B:192:0x0235, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:146:0x0240 A[Catch: all -> 0x0249, TryCatch #2 {, blocks: (B:144:0x023c, B:146:0x0240, B:147:0x0247), top: B:178:0x023c, outer: #10 }] */
    /* JADX WARN: Code duplicated, block: B:154:0x0257  */
    /* JADX WARN: Code duplicated, block: B:155:0x0258 A[Catch: all -> 0x0292, TRY_LEAVE, TryCatch #10 {all -> 0x0292, blocks: (B:140:0x0235, B:142:0x0239, B:143:0x023b, B:151:0x024b, B:152:0x024c, B:162:0x027b, B:163:0x0283, B:155:0x0258, B:156:0x0261, B:144:0x023c, B:146:0x0240, B:147:0x0247), top: B:192:0x0235, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:159:0x0276  */
    /* JADX WARN: Code duplicated, block: B:162:0x027b A[Catch: all -> 0x0292, TRY_ENTER, TryCatch #10 {all -> 0x0292, blocks: (B:140:0x0235, B:142:0x0239, B:143:0x023b, B:151:0x024b, B:152:0x024c, B:162:0x027b, B:163:0x0283, B:155:0x0258, B:156:0x0261, B:144:0x023c, B:146:0x0240, B:147:0x0247), top: B:192:0x0235, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:163:0x0283 A[Catch: all -> 0x0292, TRY_LEAVE, TryCatch #10 {all -> 0x0292, blocks: (B:140:0x0235, B:142:0x0239, B:143:0x023b, B:151:0x024b, B:152:0x024c, B:162:0x027b, B:163:0x0283, B:155:0x0258, B:156:0x0261, B:144:0x023c, B:146:0x0240, B:147:0x0247), top: B:192:0x0235, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:165:0x0289 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:166:0x028a  */
    /* JADX WARN: Code duplicated, block: B:178:0x023c A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:181:0x01d7 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:197:0x0201 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:198:0x01ff A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:199:? A[LOOP:0: B:122:0x01e7->B:199:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    public static t5.a d(Context context, boolean z2) throws t5.c, IOException {
        PackageInfo packageInfo;
        char c3;
        boolean z3;
        String str;
        t5.a aVar;
        Intent intent;
        ComponentName component;
        String packageName;
        Object[] objArr;
        Iterator<PackageInstaller.SessionInfo> it;
        try {
            boolean zBindService = false;
            Object[] objArr2 = 0;
            context.getPackageManager().getPackageInfo("com.android.vending", 0);
            t5.b.f22759a.getClass();
            AtomicBoolean atomicBoolean = t5.d.f22760a;
            try {
                context.getResources().getString(R.string.common_google_play_services_unknown_issue);
            } catch (Throwable unused) {
                Log.e("GooglePlayServicesUtil", "The Google Play services resources were not found. Check your project configuration to ensure that the resources are included.");
            }
            if (!"com.google.android.gms".equals(context.getPackageName()) && !t5.d.f22760a.get()) {
                synchronized (v5.c.f24217a) {
                    if (!v5.c.f24218b) {
                        v5.c.f24218b = true;
                        try {
                            Bundle bundle = x5.a.a(context).f14643a.getPackageManager().getApplicationInfo(context.getPackageName(), 128).metaData;
                            if (bundle != null) {
                                bundle.getString("com.google.app.id");
                                v5.c.f24219c = bundle.getInt("com.google.android.gms.version");
                            }
                        } catch (PackageManager.NameNotFoundException e3) {
                            Log.wtf("MetadataValueReader", "This should never happen.", e3);
                        }
                    }
                }
                int i6 = v5.c.f24219c;
                if (i6 == 0) {
                    throw new IllegalStateException("A required meta-data tag in your app's AndroidManifest.xml does not exist.  You must have the following declaration within the <application> element:     <meta-data android:name=\"com.google.android.gms.version\" android:value=\"@integer/google_play_services_version\" />");
                }
                if (i6 != 12451000) {
                    StringBuilder sb2 = new StringBuilder(320);
                    sb2.append("The meta-data tag in your app's AndroidManifest.xml does not have the right value.  Expected 12451000 but found ");
                    sb2.append(i6);
                    sb2.append(".  You must have the following declaration within the <application> element:     <meta-data android:name=\"com.google.android.gms.version\" android:value=\"@integer/google_play_services_version\" />");
                    throw new IllegalStateException(sb2.toString());
                }
            }
            if (f.f22766j == null) {
                f.f22766j = Boolean.valueOf(context.getPackageManager().hasSystemFeature("android.hardware.type.watch"));
            }
            if (f.f22766j.booleanValue()) {
                if (f.f22767k == null) {
                    f.f22767k = Boolean.valueOf(context.getPackageManager().hasSystemFeature("cn.google"));
                }
                f.f22767k.booleanValue();
            }
            if (f.f22768l == null) {
                f.f22768l = Boolean.valueOf(context.getPackageManager().hasSystemFeature("android.hardware.type.iot") || context.getPackageManager().hasSystemFeature("android.hardware.type.embedded"));
            }
            boolean z9 = !f.f22768l.booleanValue();
            PackageManager packageManager = context.getPackageManager();
            if (z9) {
                try {
                    packageInfo = packageManager.getPackageInfo("com.android.vending", 8256);
                } catch (PackageManager.NameNotFoundException unused2) {
                    Log.w("GooglePlayServicesUtil", "Google Play Store is missing.");
                }
            } else {
                packageInfo = null;
            }
            try {
                PackageInfo packageInfo2 = packageManager.getPackageInfo("com.google.android.gms", 64);
                synchronized (e.class) {
                    if (e.f22761h == null) {
                        synchronized (f.class) {
                            if (f.f22763e == null) {
                                f.f22763e = context.getApplicationContext();
                            } else {
                                Log.w("GoogleCertificates", "GoogleCertificates has been initialized already");
                            }
                        }
                        e.f22761h = new e(context, objArr2 == true ? 1 : 0);
                    }
                }
                try {
                    if (e.f(packageInfo2)) {
                        if (!z9 || (e.f(packageInfo) && packageInfo.signatures[0].equals(packageInfo2.signatures[0]))) {
                            int i10 = packageInfo2.versionCode;
                            if ((i10 != -1 ? i10 / 1000 : -1) < 12451) {
                                StringBuilder sb3 = new StringBuilder(77);
                                sb3.append("Google Play services out of date.  Requires 12451000 but found ");
                                sb3.append(i10);
                                Log.w("GooglePlayServicesUtil", sb3.toString());
                                c3 = 2;
                            } else {
                                ApplicationInfo applicationInfo = packageInfo2.applicationInfo;
                                if (applicationInfo == null) {
                                    try {
                                        applicationInfo = packageManager.getApplicationInfo("com.google.android.gms", 0);
                                    } catch (PackageManager.NameNotFoundException e10) {
                                        Log.wtf("GooglePlayServicesUtil", "Google Play services missing when getting application info.", e10);
                                        c3 = 1;
                                    }
                                }
                                c3 = !applicationInfo.enabled ? (char) 3 : (char) 0;
                            }
                        } else {
                            Log.w("GooglePlayServicesUtil", "Google Play Store signature invalid.");
                        }
                        if (c3 != 18) {
                            z3 = true;
                            break;
                        }
                        if (c3 == 1) {
                            try {
                                it = context.getPackageManager().getPackageInstaller().getAllSessions().iterator();
                                while (true) {
                                    if (it.hasNext()) {
                                        z3 = context.getPackageManager().getApplicationInfo("com.google.android.gms", AppTransitionParams.TransitionParams.FLAG_CROP).enabled;
                                        break;
                                    }
                                    if ("com.google.android.gms".equals(it.next().getAppPackageName())) {
                                        z3 = true;
                                        break;
                                    }
                                }
                            } catch (PackageManager.NameNotFoundException | Exception unused3) {
                                z3 = false;
                            }
                        } else {
                            z3 = false;
                        }
                        if (z3) {
                            c3 = 18;
                        }
                        if (c3 == 0 && c3 != 2) {
                            throw new IOException("Google Play services not available");
                        }
                        if (z2) {
                            str = "com.google.android.gms.ads.identifier.service.PERSISTENT_START";
                        } else {
                            str = "com.google.android.gms.ads.identifier.service.START";
                        }
                        aVar = new t5.a();
                        intent = new Intent(str);
                        intent.setPackage("com.google.android.gms");
                        if (w5.a.f24672f == null) {
                            synchronized (w5.a.f24671e) {
                                if (w5.a.f24672f == null) {
                                    w5.a.f24672f = new w5.a();
                                }
                            }
                        }
                        w5.a.f24672f.getClass();
                        component = intent.getComponent();
                        if (component == null) {
                            packageName = component.getPackageName();
                            "com.google.android.gms".equals(packageName);
                            try {
                                if ((x5.a.a(context).f14643a.getPackageManager().getApplicationInfo(packageName, 0).flags & 2097152) != 0) {
                                    objArr = true;
                                }
                            } catch (PackageManager.NameNotFoundException unused4) {
                            }
                            if (objArr == true) {
                                Log.w("ConnectionTracker", "Attempted to bind to a service in a STOPPED package.");
                            } else {
                                zBindService = context.bindService(intent, aVar, 1);
                            }
                            if (zBindService) {
                                return aVar;
                            }
                            throw new IOException("Connection failure");
                        }
                        objArr = false;
                        if (objArr == true) {
                            Log.w("ConnectionTracker", "Attempted to bind to a service in a STOPPED package.");
                        } else {
                            zBindService = context.bindService(intent, aVar, 1);
                        }
                        if (zBindService) {
                            return aVar;
                        }
                        throw new IOException("Connection failure");
                    }
                    Log.w("GooglePlayServicesUtil", "Google Play services signature invalid.");
                    if (w5.a.f24672f == null) {
                        synchronized (w5.a.f24671e) {
                            if (w5.a.f24672f == null) {
                                w5.a.f24672f = new w5.a();
                            }
                        }
                    }
                    w5.a.f24672f.getClass();
                    component = intent.getComponent();
                    if (component == null) {
                        packageName = component.getPackageName();
                        "com.google.android.gms".equals(packageName);
                        if ((x5.a.a(context).f14643a.getPackageManager().getApplicationInfo(packageName, 0).flags & 2097152) != 0) {
                            objArr = true;
                        }
                        if (objArr == true) {
                            Log.w("ConnectionTracker", "Attempted to bind to a service in a STOPPED package.");
                        } else {
                            zBindService = context.bindService(intent, aVar, 1);
                        }
                        if (zBindService) {
                            return aVar;
                        }
                        throw new IOException("Connection failure");
                    }
                    objArr = false;
                    if (objArr == true) {
                        Log.w("ConnectionTracker", "Attempted to bind to a service in a STOPPED package.");
                    } else {
                        zBindService = context.bindService(intent, aVar, 1);
                    }
                    if (zBindService) {
                        return aVar;
                    }
                    throw new IOException("Connection failure");
                } catch (Throwable th2) {
                    throw new IOException(th2);
                }
                c3 = '\t';
            } catch (PackageManager.NameNotFoundException unused5) {
                Log.w("GooglePlayServicesUtil", "Google Play services is missing.");
            }
            if (c3 != 18) {
                z3 = true;
                break;
            }
            if (c3 == 1) {
                it = context.getPackageManager().getPackageInstaller().getAllSessions().iterator();
                while (true) {
                    if (it.hasNext()) {
                        z3 = context.getPackageManager().getApplicationInfo("com.google.android.gms", AppTransitionParams.TransitionParams.FLAG_CROP).enabled;
                        break;
                    }
                    if ("com.google.android.gms".equals(it.next().getAppPackageName())) {
                        z3 = true;
                        break;
                    }
                }
            } else {
                z3 = false;
            }
            if (z3) {
                c3 = 18;
            }
            if (c3 == 0) {
            }
            if (z2) {
                str = "com.google.android.gms.ads.identifier.service.PERSISTENT_START";
            } else {
                str = "com.google.android.gms.ads.identifier.service.START";
            }
            aVar = new t5.a();
            intent = new Intent(str);
            intent.setPackage("com.google.android.gms");
        } catch (PackageManager.NameNotFoundException unused6) {
            throw new t5.c();
        }
    }

    public static z5.b e(t5.a aVar) throws IOException {
        try {
            IBinder iBinderA = aVar.a(TimeUnit.MILLISECONDS);
            int i6 = z5.c.f26212e;
            IInterface iInterfaceQueryLocalInterface = iBinderA.queryLocalInterface("com.google.android.gms.ads.identifier.internal.IAdvertisingIdService");
            return iInterfaceQueryLocalInterface instanceof z5.b ? (z5.b) iInterfaceQueryLocalInterface : new z5.d(iBinderA);
        } catch (InterruptedException unused) {
            throw new IOException("Interrupted exception");
        } catch (Throwable th2) {
            throw new IOException(th2);
        }
    }

    public static void g(j0 j0Var, boolean z2, float f10, long j10, String str, Throwable th2) {
        String str2;
        if (Math.random() > f10) {
            return;
        }
        HashMap map = new HashMap();
        map.put("app_context", z2 ? "1" : "0");
        if (j0Var != null) {
            map.put("limit_ad_tracking", j0Var.f10226c ? "1" : "0");
        }
        if (j0Var != null && (str2 = j0Var.f10225b) != null) {
            map.put("ad_id_size", Integer.toString(str2.length()));
        }
        if (th2 != null) {
            map.put("error", th2.getClass().getName());
        }
        if (str != null && !str.isEmpty()) {
            map.put("experiment_id", str);
        }
        map.put("tag", "AdvertisingIdClient");
        map.put("time_spent", Long.toString(j10));
        new c(map).start();
    }

    public final void a() {
        k9.a.k("Calling this from your main thread can lead to deadlock");
        synchronized (this) {
            if (this.f22011f == null || this.f22006a == null) {
                return;
            }
            try {
                if (this.f22008c) {
                    if (w5.a.f24672f == null) {
                        synchronized (w5.a.f24671e) {
                            if (w5.a.f24672f == null) {
                                w5.a.f24672f = new w5.a();
                            }
                        }
                    }
                    w5.a aVar = w5.a.f24672f;
                    Context context = this.f22011f;
                    t5.a aVar2 = this.f22006a;
                    aVar.getClass();
                    context.unbindService(aVar2);
                }
            } catch (Throwable th2) {
                Log.i("AdvertisingIdClient", "AdvertisingIdClient unbindService failed.", th2);
            }
            this.f22008c = false;
            this.f22007b = null;
            this.f22006a = null;
        }
    }

    /* JADX WARN: Code duplicated, block: B:29:0x003e A[Catch: all -> 0x00d8, TRY_LEAVE, TryCatch #4 {, blocks: (B:4:0x0006, B:6:0x000a, B:7:0x000c, B:13:0x0016, B:14:0x0019, B:17:0x001e, B:18:0x0025, B:20:0x0027, B:21:0x002e, B:26:0x0039, B:27:0x003a, B:29:0x003e, B:31:0x0042, B:33:0x0060, B:35:0x008c, B:38:0x0096, B:39:0x009c, B:49:0x00aa, B:50:0x00ad, B:56:0x00b5, B:57:0x00b8, B:60:0x00c8, B:61:0x00cf, B:58:0x00b9, B:59:0x00c7, B:62:0x00d0, B:63:0x00d7, B:8:0x000d, B:10:0x0011, B:12:0x0015, B:22:0x002f, B:23:0x0036), top: B:72:0x0006, inners: #0, #3, #6 }] */
    /* JADX WARN: Code duplicated, block: B:37:0x0095  */
    /* JADX WARN: Code duplicated, block: B:60:0x00c8 A[Catch: all -> 0x00d8, TryCatch #4 {, blocks: (B:4:0x0006, B:6:0x000a, B:7:0x000c, B:13:0x0016, B:14:0x0019, B:17:0x001e, B:18:0x0025, B:20:0x0027, B:21:0x002e, B:26:0x0039, B:27:0x003a, B:29:0x003e, B:31:0x0042, B:33:0x0060, B:35:0x008c, B:38:0x0096, B:39:0x009c, B:49:0x00aa, B:50:0x00ad, B:56:0x00b5, B:57:0x00b8, B:60:0x00c8, B:61:0x00cf, B:58:0x00b9, B:59:0x00c7, B:62:0x00d0, B:63:0x00d7, B:8:0x000d, B:10:0x0011, B:12:0x0015, B:22:0x002f, B:23:0x0036), top: B:72:0x0006, inners: #0, #3, #6 }] */
    /* JADX WARN: Code duplicated, block: B:62:0x00d0 A[Catch: all -> 0x00d8, TryCatch #4 {, blocks: (B:4:0x0006, B:6:0x000a, B:7:0x000c, B:13:0x0016, B:14:0x0019, B:17:0x001e, B:18:0x0025, B:20:0x0027, B:21:0x002e, B:26:0x0039, B:27:0x003a, B:29:0x003e, B:31:0x0042, B:33:0x0060, B:35:0x008c, B:38:0x0096, B:39:0x009c, B:49:0x00aa, B:50:0x00ad, B:56:0x00b5, B:57:0x00b8, B:60:0x00c8, B:61:0x00cf, B:58:0x00b9, B:59:0x00c7, B:62:0x00d0, B:63:0x00d7, B:8:0x000d, B:10:0x0011, B:12:0x0015, B:22:0x002f, B:23:0x0036), top: B:72:0x0006, inners: #0, #3, #6 }] */
    /* JADX WARN: Code duplicated, block: B:67:0x0042 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    public final j0 c() {
        z5.b bVar;
        j0 j0Var;
        Parcel parcelObtain;
        Parcel parcelObtain2;
        Parcel parcelObtain3;
        Parcel parcelObtain4;
        k9.a.k("Calling this from your main thread can lead to deadlock");
        synchronized (this) {
            if (!this.f22008c) {
                synchronized (this.f22009d) {
                    a aVar = this.f22010e;
                    if (aVar == null || !aVar.f22005j) {
                        throw new IOException("AdvertisingIdClient is not connected.");
                    }
                }
                try {
                    f();
                    if (!this.f22008c) {
                        throw new IOException("AdvertisingIdClient cannot reconnect.");
                    }
                    if (this.f22006a != null) {
                        throw new NullPointerException("null reference");
                    }
                    bVar = this.f22007b;
                    if (bVar != null) {
                        throw new NullPointerException("null reference");
                    }
                    try {
                        z5.d dVar = (z5.d) bVar;
                        dVar.getClass();
                        parcelObtain = Parcel.obtain();
                        parcelObtain.writeInterfaceToken("com.google.android.gms.ads.identifier.internal.IAdvertisingIdService");
                        parcelObtain2 = Parcel.obtain();
                        try {
                            try {
                                dVar.f26213e.transact(1, parcelObtain, parcelObtain2, 0);
                                parcelObtain2.readException();
                                parcelObtain.recycle();
                                String string = parcelObtain2.readString();
                                parcelObtain2.recycle();
                                z5.d dVar2 = (z5.d) this.f22007b;
                                dVar2.getClass();
                                parcelObtain3 = Parcel.obtain();
                                parcelObtain3.writeInterfaceToken("com.google.android.gms.ads.identifier.internal.IAdvertisingIdService");
                                int i6 = z5.a.f26211a;
                                parcelObtain3.writeInt(1);
                                parcelObtain4 = Parcel.obtain();
                                try {
                                    try {
                                        dVar2.f26213e.transact(2, parcelObtain3, parcelObtain4, 0);
                                        parcelObtain4.readException();
                                        parcelObtain3.recycle();
                                        boolean z2 = parcelObtain4.readInt() != 0;
                                        parcelObtain4.recycle();
                                        j0Var = new j0(string, z2);
                                    } catch (RuntimeException e3) {
                                        parcelObtain4.recycle();
                                        throw e3;
                                    }
                                } catch (Throwable th2) {
                                    parcelObtain3.recycle();
                                    throw th2;
                                }
                            } catch (RuntimeException e10) {
                                parcelObtain2.recycle();
                                throw e10;
                            }
                        } catch (Throwable th3) {
                            parcelObtain.recycle();
                            throw th3;
                        }
                    } catch (RemoteException e11) {
                        Log.i("AdvertisingIdClient", "GMS remote exception ", e11);
                        throw new IOException("Remote exception");
                    }
                } catch (Exception e12) {
                    throw new IOException("AdvertisingIdClient cannot reconnect.", e12);
                }
            } else {
                if (this.f22006a != null) {
                    throw new NullPointerException("null reference");
                }
                bVar = this.f22007b;
                if (bVar != null) {
                    throw new NullPointerException("null reference");
                }
                z5.d dVar3 = (z5.d) bVar;
                dVar3.getClass();
                parcelObtain = Parcel.obtain();
                parcelObtain.writeInterfaceToken("com.google.android.gms.ads.identifier.internal.IAdvertisingIdService");
                parcelObtain2 = Parcel.obtain();
                dVar3.f26213e.transact(1, parcelObtain, parcelObtain2, 0);
                parcelObtain2.readException();
                parcelObtain.recycle();
                String string2 = parcelObtain2.readString();
                parcelObtain2.recycle();
                z5.d dVar4 = (z5.d) this.f22007b;
                dVar4.getClass();
                parcelObtain3 = Parcel.obtain();
                parcelObtain3.writeInterfaceToken("com.google.android.gms.ads.identifier.internal.IAdvertisingIdService");
                int i10 = z5.a.f26211a;
                parcelObtain3.writeInt(1);
                parcelObtain4 = Parcel.obtain();
                dVar4.f26213e.transact(2, parcelObtain3, parcelObtain4, 0);
                parcelObtain4.readException();
                parcelObtain3.recycle();
                if (parcelObtain4.readInt() != 0) {
                }
                parcelObtain4.recycle();
                j0Var = new j0(string2, z2);
            }
            throw th;
        }
        h();
        return j0Var;
    }

    public final void f() {
        k9.a.k("Calling this from your main thread can lead to deadlock");
        synchronized (this) {
            if (this.f22008c) {
                a();
            }
            t5.a aVarD = d(this.f22011f, this.f22012g);
            this.f22006a = aVarD;
            this.f22007b = e(aVarD);
            this.f22008c = true;
        }
    }

    public final void finalize() throws Throwable {
        a();
        super.finalize();
    }

    public final void h() {
        synchronized (this.f22009d) {
            a aVar = this.f22010e;
            if (aVar != null) {
                aVar.f22004i.countDown();
                try {
                    this.f22010e.join();
                } catch (InterruptedException unused) {
                }
            }
            if (this.f22013h > 0) {
                this.f22010e = new a(this, this.f22013h);
            }
        }
    }
}

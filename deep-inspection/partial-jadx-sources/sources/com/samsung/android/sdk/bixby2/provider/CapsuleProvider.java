package com.samsung.android.sdk.bixby2.provider;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.PackageManager;
import android.content.pm.Signature;
import android.database.Cursor;
import android.net.Uri;
import android.os.Binder;
import android.os.Build;
import android.os.Bundle;
import android.support.v4.media.e;
import android.text.TextUtils;
import android.util.Base64;
import android.util.Log;
import androidx.lifecycle.CoroutineLiveDataKt;
import com.honeyspace.common.log.LoggingConstants;
import java.util.Arrays;
import java.util.HashMap;
import ph.a;

/* JADX INFO: loaded from: classes2.dex */
public class CapsuleProvider extends ContentProvider {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final boolean f7657h = "user".equals(Build.TYPE);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final Signature f7658i = new Signature(Base64.decode("MIIE1DCCA7ygAwIBAgIJANIJlaecDarWMA0GCSqGSIb3DQEBBQUAMIGiMQswCQYDVQQGEwJLUjEUMBIGA1UECBMLU291dGggS29yZWExEzARBgNVBAcTClN1d29uIENpdHkxHDAaBgNVBAoTE1NhbXN1bmcgQ29ycG9yYXRpb24xDDAKBgNVBAsTA0RNQzEVMBMGA1UEAxMMU2Ftc3VuZyBDZXJ0MSUwIwYJKoZIhvcNAQkBFhZhbmRyb2lkLm9zQHNhbXN1bmcuY29tMB4XDTExMDYyMjEyMjUxMloXDTM4MTEwNzEyMjUxMlowgaIxCzAJBgNVBAYTAktSMRQwEgYDVQQIEwtTb3V0aCBLb3JlYTETMBEGA1UEBxMKU3V3b24gQ2l0eTEcMBoGA1UEChMTU2Ftc3VuZyBDb3Jwb3JhdGlvbjEMMAoGA1UECxMDRE1DMRUwEwYDVQQDEwxTYW1zdW5nIENlcnQxJTAjBgkqhkiG9w0BCQEWFmFuZHJvaWQub3NAc2Ftc3VuZy5jb20wggEgMA0GCSqGSIb3DQEBAQUAA4IBDQAwggEIAoIBAQDJhjhKPh8vsgZnDnjvIyIVwNJvRaInKNuZpE2hHDWsM6cf4HHEotaCWptMiLMz7ZbzxebGZtYPPulMSQiFq8+NxmD3B6q8d+rT4tDYrugQjBXNJg8uhQQsKNLyktqjxtoMe/I5HbeEGq3o/fDJ0N7893Ek5tLeCp4NLadGw2cOT/zchbcBu0dEhhuW/3MR2jYDxaEDNuVf+jS0NT7tyF9RAV4VGMZ+MJ45+HY5/xeBB/EJzRhBGmB38mlktuY/inC5YZ2wQwajI8Gh0jr4Z+GfFPVw/+Vz0OOgwrMGMqrsMXM4CZS+HjQeOpC9LkthVIH0bbOeqDgWRI7DX+sXNcHzAgEDo4IBCzCCAQcwHQYDVR0OBBYEFJMsOvcLYnoMdhC1oOdCfWz66j8eMIHXBgNVHSMEgc8wgcyAFJMsOvcLYnoMdhC1oOdCfWz66j8eoYGopIGlMIGiMQswCQYDVQQGEwJLUjEUMBIGA1UECBMLU291dGggS29yZWExEzARBgNVBAcTClN1d29uIENpdHkxHDAaBgNVBAoTE1NhbXN1bmcgQ29ycG9yYXRpb24xDDAKBgNVBAsTA0RNQzEVMBMGA1UEAxMMU2Ftc3VuZyBDZXJ0MSUwIwYJKoZIhvcNAQkBFhZhbmRyb2lkLm9zQHNhbXN1bmcuY29tggkA0gmVp5wNqtYwDAYDVR0TBAUwAwEB/zANBgkqhkiG9w0BAQUFAAOCAQEAMpYB/kDgNqSobMXUndjBtUFZmOcmN1OLDUMDaaxRUw9jqs6MAZoaZmFqLxuyxfq9bzEyYfOA40cWI/BT2ePFP1/W0ZZdewAOTcJEwbJ+L+mjI/8Hf1LEZ16GJHqoARhxN+MMm78BxWekKZ20vwslt9cQenuB7hAvcv9HlQFk4mdS4RTEL4udKkLnMIiX7GQOoZJO0Tq76dEgkSti9JJkk6htuUwLRvRMYWHVjC9kgWSJDFEt+yjULIVb9HDb7i2raWDK0E6B9xUl3tRs3Q81n5nEYNufAH2WzoO0shisLYLEjxJgjUaXM/BaM3VZRmnMv4pJVUTWxXAek2nAjIEBWA==", 0));

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final Signature f7659j = new Signature("3082040e308202f6a0030201020206017ce4114f86300d06092a864886f70d01010505003081bd310b3009060355040613024b52311a30180603550408131152657075626c6963206f66204b6f726561311330110603550407130a5375776f6e204369747931253023060355040a131c53616d73756e6720456c656374726f6e69637320436f2e204c74642e31273025060355040b131e4d6f62696c6520436f6d6d756e69636174696f6e7320427573696e657373312d302b0603550403132453616d73756e6720506c6174666f726d204b657920666f7220494f542064657669636573301e170d3231313130333034333135325a170d3431313130323135303030305a3081bd310b3009060355040613024b52311a30180603550408131152657075626c6963206f66204b6f726561311330110603550407130a5375776f6e204369747931253023060355040a131c53616d73756e6720456c656374726f6e69637320436f2e204c74642e31273025060355040b131e4d6f62696c6520436f6d6d756e69636174696f6e7320427573696e657373312d302b0603550403132453616d73756e6720506c6174666f726d204b657920666f7220494f54206465766963657330820122300d06092a864886f70d01010105000382010f003082010a0282010100b59bf685e92c3075041ec8952a511d23ea013c70af115d4aae07307cf86e7a7d9fd253cb405a394ce7767859f576ab7d5202210223e6f2ae2d52a9347933fadc9ff3396ffc784b68f2c106f6038a49b779f6221a1e5c1f636e96aacefec6ca460fe54b93d41ca6b16583411b6bf8eeae8014f8c46a1101445b9c42c3e2eee893d8c300e3ebab428e77a0d9f7acf7992c46649e6b8a206d249fda97978572428b38dbb7d71d715005080b7d3bcbc7280d321d299e09c8981eec7699a533049fff0c1c48f152fa16db0d1776dfe31db7735bb53633b6dc8f4b0c6effea9152d431ec48dbea09523fe1b0d3e1cb54b9e5e4b107ebae7b9d3b33dd1b77baedd9b0590203010001a3123010300e0603551d0f0101ff0404030205a0300d06092a864886f70d010105050003820101006fd7b92f463a1d2f5fc08dd3b06880a12afe76c80dc47f0113f06016de59a77859be19515c5b93285acb25e2701d832bef6fc4c489e081cffcd1fb3930420cf757eceb9b1f64cfe0ca705b00f73b7d0431aeb616085d3d1b392a41802e144acbf49d841ac9787988915446283d61cb4cc25272460a9d0717539f64feacb19042d027b3242f4332ee869f0d8254d514d9824f01b806470a637a124beb66ecf1ade20cbcac371c44b4595e9528c6b43dd3ae967c2d71134425d1684949b13f312b9c48f156c18431fb3d82b6f67bc04be8d1b4cf17042d91a0159471f90672e2f29e181ec106696de357b0c6398031c2806b5e8b4db606ee0d2e718a5a92218281");

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final HashMap f7660k = new HashMap();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static boolean f7661l = false;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static boolean f7662m = false;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final Object f7663n = new Object();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Object f7664e = new Object();

    public static void a(String str) {
        HashMap map = f7660k;
        e.w(map.get(str));
        Object obj = f7663n;
        synchronized (obj) {
            if (f7662m) {
                obj.wait(3000L);
                e.w(map.get(str));
            }
        }
    }

    public static boolean b(PackageManager packageManager, String str) {
        try {
            Signature[] signatureArr = packageManager.getPackageInfo(str, 64).signatures;
            return signatureArr != null && signatureArr.length > 0 && (f7658i.equals(signatureArr[0]) || f7659j.equals(signatureArr[0]));
        } catch (PackageManager.NameNotFoundException e3) {
            e3.printStackTrace();
        }
    }

    public static Bundle c(int i6, String str) {
        Bundle bundle = new Bundle();
        bundle.putInt("status_code", i6);
        if (TextUtils.isEmpty(str) && i6 == -1) {
            str = "Failed to execute action.";
            Log.e("CapsuleProvider_1.0.26", "Failed to execute action.");
        }
        bundle.putString("status_message", str);
        return bundle;
    }

    /* JADX WARN: Code duplicated, block: B:101:0x01a5  */
    /* JADX WARN: Code duplicated, block: B:103:0x0150 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:106:0x0118 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:110:0x00e2 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:112:0x0122 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:30:0x0078  */
    /* JADX WARN: Code duplicated, block: B:32:0x007e  */
    /* JADX WARN: Code duplicated, block: B:41:0x00b2  */
    /* JADX WARN: Code duplicated, block: B:47:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:55:0x00fd  */
    /* JADX WARN: Code duplicated, block: B:57:0x010b  */
    /* JADX WARN: Code duplicated, block: B:59:0x0113  */
    /* JADX WARN: Code duplicated, block: B:63:0x011c A[DONT_GENERATE] */
    /* JADX WARN: Code duplicated, block: B:68:0x0126 A[Catch: all -> 0x013f, TryCatch #5 {, blocks: (B:66:0x0122, B:68:0x0126, B:69:0x012d), top: B:112:0x0122 }] */
    /* JADX WARN: Code duplicated, block: B:76:0x0142 A[Catch: all -> 0x014a, TRY_ENTER, TryCatch #2 {, blocks: (B:61:0x0118, B:76:0x0142, B:77:0x0149), top: B:106:0x0118 }] */
    /* JADX WARN: Code duplicated, block: B:81:0x014d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:82:0x014f  */
    /* JADX WARN: Code duplicated, block: B:94:0x0192  */
    /* JADX WARN: Code duplicated, block: B:99:0x019d  */
    @Override // android.content.ContentProvider
    public final Bundle call(String str, String str2, Bundle bundle) {
        char c3;
        Object obj;
        a aVar;
        IntentFilter intentFilter;
        Log.i("CapsuleProvider_1.0.26", "call()");
        if (bundle != null) {
            bundle.toString();
        }
        int callingUid = Binder.getCallingUid();
        PackageManager packageManager = getContext().getPackageManager();
        String[] packagesForUid = packageManager.getPackagesForUid(callingUid);
        if (packagesForUid != null) {
            int length = packagesForUid.length;
            int i6 = 0;
            while (true) {
                if (i6 < length) {
                    String str3 = packagesForUid[i6];
                    boolean zEquals = "com.samsung.android.bixby.agent".equals(str3);
                    boolean z2 = f7657h;
                    if (zEquals || "com.samsung.android.app.routines".equals(str3)) {
                        if (!z2 || b(packageManager, str3)) {
                            c3 = 1;
                        } else {
                            i6++;
                        }
                    } else if (!"com.samsung.android.mdx".equals(str3) || (z2 && !b(packageManager, str3))) {
                        i6++;
                    } else {
                        c3 = 3;
                    }
                } else {
                    Log.e("CapsuleProvider_1.0.26", "Not allowed to access capsule provider. package (s): " + Arrays.toString(packagesForUid));
                }
                if (c3 != 2) {
                    throw new SecurityException("not permission to access capsule provider.");
                }
                if (!TextUtils.isEmpty(str)) {
                    throw new IllegalArgumentException("method is null or empty. pass valid action name.");
                }
                if (!f7661l && getContext() != null) {
                    aVar = new a();
                    intentFilter = new IntentFilter();
                    intentFilter.addAction("com.samsung.android.sdk.bixby2.ACTION_APPLICATION_TRIGGER");
                    if (Build.VERSION.SDK_INT >= 34 || getContext().getApplicationInfo().targetSdkVersion < 34) {
                        getContext().registerReceiver(aVar, intentFilter);
                    } else {
                        getContext().registerReceiver(aVar, intentFilter, 4);
                    }
                    Log.i("CapsuleProvider_1.0.26", "ApplicationTriggerReceiver registered");
                    Intent intent = new Intent();
                    intent.setPackage(getContext().getPackageName());
                    intent.setAction("com.samsung.android.sdk.bixby2.ACTION_APPLICATION_TRIGGER");
                    intent.addFlags(268435456);
                    getContext().sendBroadcast(intent);
                }
                obj = f7663n;
                synchronized (obj) {
                    if (!f7661l) {
                        try {
                            obj.wait(CoroutineLiveDataKt.DEFAULT_TIMEOUT);
                        } catch (InterruptedException e3) {
                            Log.e("CapsuleProvider_1.0.26", "interrupted exception");
                            e3.printStackTrace();
                        }
                    }
                }
                if (!f7661l) {
                    Log.e("CapsuleProvider_1.0.26", "App initialization error.");
                    return c(-1, "Initialization Failure..");
                }
                if (!str.equals("getAppContext")) {
                    String str4 = nh.a.f18215a;
                    synchronized (nh.a.class) {
                        if (nh.a.f18216b != null) {
                            throw new IllegalStateException("The Sbixby instance is NULL. do initialize Sbixby before accessing instance.");
                        }
                    }
                    qh.a aVar2 = qh.a.f20935e;
                    synchronized (qh.a.class) {
                        if (qh.a.f20935e == null) {
                            qh.a.f20935e = new qh.a();
                        }
                        qh.a aVar3 = qh.a.f20935e;
                    }
                    getContext();
                    aVar3.getClass();
                    Log.e(LoggingConstants.VALUE_A, "StateHandler.Callback instance is null");
                    return null;
                }
                if (bundle != null) {
                    throw new IllegalArgumentException("action params are EMPTY.");
                }
                synchronized (this) {
                    try {
                        Log.i("CapsuleProvider_1.0.26", "executeAction()");
                        a(str);
                        Log.e("CapsuleProvider_1.0.26", "Handler not found!!..");
                        Bundle bundleC = c(-2, "Action handler not found");
                    } catch (Exception e10) {
                        Log.e("CapsuleProvider_1.0.26", "Unable to execute action." + e10);
                        e10.printStackTrace();
                        return c(-1, e10.toString());
                    }
                }
                return bundleC;
            }
        }
        Log.e("CapsuleProvider_1.0.26", "packages is null");
        c3 = 2;
        if (c3 != 2) {
            throw new SecurityException("not permission to access capsule provider.");
        }
        if (!TextUtils.isEmpty(str)) {
            throw new IllegalArgumentException("method is null or empty. pass valid action name.");
        }
        if (!f7661l) {
            aVar = new a();
            intentFilter = new IntentFilter();
            intentFilter.addAction("com.samsung.android.sdk.bixby2.ACTION_APPLICATION_TRIGGER");
            if (Build.VERSION.SDK_INT >= 34) {
                getContext().registerReceiver(aVar, intentFilter);
            } else {
                getContext().registerReceiver(aVar, intentFilter);
            }
            Log.i("CapsuleProvider_1.0.26", "ApplicationTriggerReceiver registered");
            Intent intent2 = new Intent();
            intent2.setPackage(getContext().getPackageName());
            intent2.setAction("com.samsung.android.sdk.bixby2.ACTION_APPLICATION_TRIGGER");
            intent2.addFlags(268435456);
            getContext().sendBroadcast(intent2);
        }
        obj = f7663n;
        synchronized (obj) {
            if (!f7661l) {
                obj.wait(CoroutineLiveDataKt.DEFAULT_TIMEOUT);
            }
            if (!f7661l) {
                Log.e("CapsuleProvider_1.0.26", "App initialization error.");
                return c(-1, "Initialization Failure..");
            }
            if (!str.equals("getAppContext")) {
                if (bundle != null) {
                    throw new IllegalArgumentException("action params are EMPTY.");
                }
                synchronized (this) {
                    Log.i("CapsuleProvider_1.0.26", "executeAction()");
                    a(str);
                    Log.e("CapsuleProvider_1.0.26", "Handler not found!!..");
                    Bundle bundleC2 = c(-2, "Action handler not found");
                    return bundleC2;
                }
            }
            String str5 = nh.a.f18215a;
            synchronized (nh.a.class) {
                if (nh.a.f18216b != null) {
                    throw new IllegalStateException("The Sbixby instance is NULL. do initialize Sbixby before accessing instance.");
                }
                qh.a aVar4 = qh.a.f20935e;
                synchronized (qh.a.class) {
                    if (qh.a.f20935e == null) {
                        qh.a.f20935e = new qh.a();
                    }
                    qh.a aVar5 = qh.a.f20935e;
                    getContext();
                    aVar5.getClass();
                    Log.e(LoggingConstants.VALUE_A, "StateHandler.Callback instance is null");
                    return null;
                }
            }
        }
    }

    @Override // android.content.ContentProvider
    public final int delete(Uri uri, String str, String[] strArr) {
        return 0;
    }

    @Override // android.content.ContentProvider
    public final String getType(Uri uri) {
        return "actionUri";
    }

    @Override // android.content.ContentProvider
    public final Uri insert(Uri uri, ContentValues contentValues) {
        return null;
    }

    @Override // android.content.ContentProvider
    public final boolean onCreate() {
        Log.i("CapsuleProvider_1.0.26", "onCreate");
        f7662m = true;
        return true;
    }

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        return null;
    }

    @Override // android.content.ContentProvider
    public final int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        return 0;
    }
}

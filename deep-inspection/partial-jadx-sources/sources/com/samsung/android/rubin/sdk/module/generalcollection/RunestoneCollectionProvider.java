package com.samsung.android.rubin.sdk.module.generalcollection;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import com.honeyspace.transition.delegate.a;
import com.samsung.android.rubin.sdk.common.AppVersion;
import com.samsung.android.rubin.sdk.common.AppVersionKt;
import com.samsung.android.rubin.sdk.common.RunestoneModule;
import com.samsung.android.rubin.sdk.common.RunestoneVersion;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.ApiResultNotAvailableException;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.generalcollection.batch.BatchCollection;
import com.samsung.android.rubin.sdk.module.generalcollection.batch.BatchCollectionKt;
import com.samsung.android.rubin.sdk.module.generalcollection.model.MultiCollectionLog;
import com.samsung.android.rubin.sdk.module.generalpreference.GeneralPreferenceResultCode;
import com.samsung.android.rubin.sdk.util.HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1;
import dn.d;
import dn.e;
import gi.k;
import java.lang.reflect.Constructor;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import k9.c;
import kotlin.jvm.internal.a0;
import mm.n;
import nm.j;
import t5.f;

/* JADX INFO: loaded from: classes2.dex */
public abstract class RunestoneCollectionProvider extends ContentProvider {
    private final int processMethod(String str, Bundle bundle) {
        if (!k.d(str, "batch_collect")) {
            return 101;
        }
        new Thread(new a(this, bundle.getLong("start_time", 0L), bundle.getLong("end_time", Long.MAX_VALUE), bundle.getString("token", ""))).start();
        return 1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void processMethod$lambda$1(final RunestoneCollectionProvider runestoneCollectionProvider, final long j10, final long j11, final String str) {
        k.m(runestoneCollectionProvider, "this$0");
        runestoneCollectionProvider.onCollectionRequested(j10, j11, new RunestoneCollectionListener() { // from class: com.samsung.android.rubin.sdk.module.generalcollection.RunestoneCollectionProvider$processMethod$1$1
            @Override // com.samsung.android.rubin.sdk.module.generalcollection.RunestoneCollectionListener
            public void onComplete(String str2, List<? extends Map<String, String>> list) {
                k.m(str2, "collectionId");
                k.m(list, "data");
                try {
                    RunestoneCollectionProvider runestoneCollectionProvider2 = this.this$0;
                    String str3 = str;
                    k.l(str3, "token");
                    runestoneCollectionProvider2.sendBatchCollectionLog(str3, j10, j11, new MultiCollectionLog(str2, list, 0L, null, 12, null));
                } catch (Exception e3) {
                    e3.printStackTrace();
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final ApiResult<n, CollectionResultCode> sendBatchCollectionLog(String str, long j10, long j11, MultiCollectionLog multiCollectionLog) {
        Object next;
        Object next2;
        String str2;
        Pattern patternCompile;
        Constructor<?>[] constructors;
        Constructor constructor;
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        RunestoneCollectionProvider$sendBatchCollectionLog$$inlined$get$1 runestoneCollectionProvider$sendBatchCollectionLog$$inlined$get$1 = RunestoneCollectionProvider$sendBatchCollectionLog$$inlined$get$1.INSTANCE;
        List<Class<? extends BatchCollection>> batchCollectionModules = BatchCollectionKt.getBatchCollectionModules();
        String strI = com.honeyspace.ui.common.parser.a.i((Context) runestoneCollectionProvider$sendBatchCollectionLog$$inlined$get$1.mo181invoke());
        Object[] objArrCopyOf = Arrays.copyOf(new Object[0], 0);
        AppVersion appVersion = new AppVersion(strI);
        ArrayList arrayList = new ArrayList(cn.n.u0(batchCollectionModules, 10));
        Iterator<T> it = batchCollectionModules.iterator();
        while (it.hasNext()) {
            Class cls = (Class) it.next();
            AppVersion runestoneVersion = AppVersionKt.getRunestoneVersion(cls);
            if (runestoneVersion == null) {
                runestoneVersion = AppVersionKt.getUNKNOWN_VERSION();
            }
            arrayList.add(new RunestoneModule(cls, runestoneVersion));
        }
        ArrayList arrayList2 = new ArrayList();
        Iterator it2 = arrayList.iterator();
        while (true) {
            if (!it2.hasNext()) {
                break;
            }
            Object next3 = it2.next();
            if (((RunestoneModule) next3).getVersion().compareTo(appVersion) <= 0) {
                arrayList2.add(next3);
            }
        }
        Iterator it3 = arrayList2.iterator();
        if (it3.hasNext()) {
            next = it3.next();
            if (it3.hasNext()) {
                AppVersion version = ((RunestoneModule) next).getVersion();
                do {
                    Object next4 = it3.next();
                    AppVersion version2 = ((RunestoneModule) next4).getVersion();
                    if (version.compareTo(version2) < 0) {
                        next = next4;
                        version = version2;
                    }
                } while (it3.hasNext());
            }
        } else {
            next = null;
        }
        RunestoneModule runestoneModule = (RunestoneModule) next;
        Class<?> clazz = runestoneModule != null ? runestoneModule.getClazz() : null;
        Object objNewInstance = (clazz == null || (constructors = clazz.getConstructors()) == null || (constructor = (Constructor) j.f1(constructors)) == null) ? null : constructor.newInstance(Arrays.copyOf(objArrCopyOf, objArrCopyOf.length));
        if (!(objNewInstance != null ? objNewInstance instanceof BatchCollection : true)) {
            objNewInstance = null;
        }
        BatchCollection batchCollection = (BatchCollection) objNewInstance;
        CollectionResultCode.Companion companion = CollectionResultCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL2 = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (batchCollection != null) {
                StackTraceElement[] stackTrace = Thread.currentThread().getStackTrace();
                k.l(stackTrace, "currentThread().stackTrace");
                ArrayList arrayList3 = new ArrayList(stackTrace.length);
                for (StackTraceElement stackTraceElement : stackTrace) {
                    arrayList3.add(stackTraceElement.toString());
                }
                Iterator it4 = arrayList3.iterator();
                do {
                    if (!it4.hasNext()) {
                        next2 = null;
                        break;
                    }
                    next2 = it4.next();
                    str2 = (String) next2;
                    k.l(str2, "stack");
                    patternCompile = Pattern.compile("\\.Runestone.+Api\\.");
                    k.l(patternCompile, "compile(pattern)");
                } while (!patternCompile.matcher(str2).find());
                String str3 = (String) next2;
                if (str3 != null) {
                    Pattern patternCompile2 = Pattern.compile("\\.Runestone.+Api\\.([^kt].+)");
                    k.l(patternCompile2, "compile(pattern)");
                    Matcher matcher = patternCompile2.matcher(str3);
                    k.l(matcher, "nativePattern.matcher(input)");
                    e eVar = !matcher.find(0) ? null : new e(matcher, str3);
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(batchCollection.getClass()).b() + " -> " + (eVar != null ? (String) ((d) eVar.a()).get(1) : null));
                }
                ApiResult<n, CollectionResultCode> apiResultSubmitLogBulk = batchCollection.submitLogBulk(str, j10, j11, multiCollectionLog);
                if (apiResultSubmitLogBulk != null) {
                    return apiResultSubmitLogBulk;
                }
            }
            return new ApiResult.ERROR(companion.getResultNotSupportedRunestoneVersion());
        } catch (ApiResultNotAvailableException e3) {
            InjectorKt.e(GeneralPreferenceResultCode.Companion.getLogger(), "Api result not available, " + e3.getMessage());
            return new ApiResult.ERROR(companion.getResultNotDefinedError());
        } catch (SecurityException unused) {
            return new ApiResult.ERROR(companion.getResultNotAllowedPackage());
        } catch (Exception e10) {
            InjectorKt.e(com.honeyspace.ui.common.parser.a.t(GeneralPreferenceResultCode.Companion, "Error occurred while using api"), c.S0(e10));
            return new ApiResult.ERROR(companion.getResultNotDefinedError());
        }
    }

    @Override // android.content.ContentProvider
    public Bundle call(String str, String str2, Bundle bundle) {
        k.m(str, "method");
        int iProcessMethod = 100;
        if (k.d(getCallingPackage(), RunestoneVersion.RUNESTONE_PACKAGE)) {
            Context context = getContext();
            boolean z2 = false;
            try {
                String strQ = f.q(context, getCallingPackage());
                if (strQ != null) {
                    String strQ2 = f.q(context, "android");
                    if (strQ2 != null ? strQ2.equals(strQ) : false) {
                        z2 = true;
                    }
                }
            } catch (Exception unused) {
            }
            if (z2) {
                iProcessMethod = bundle == null ? 9 : processMethod(str, bundle);
            }
        }
        Bundle bundle2 = new Bundle();
        bundle2.putInt("result", iProcessMethod);
        return bundle2;
    }

    @Override // android.content.ContentProvider
    public int delete(Uri uri, String str, String[] strArr) {
        k.m(uri, "uri");
        return -1;
    }

    @Override // android.content.ContentProvider
    public String getType(Uri uri) {
        k.m(uri, "uri");
        return null;
    }

    @Override // android.content.ContentProvider
    public Uri insert(Uri uri, ContentValues contentValues) {
        k.m(uri, "uri");
        return null;
    }

    public abstract void onCollectionRequested(long j10, long j11, RunestoneCollectionListener runestoneCollectionListener);

    @Override // android.content.ContentProvider
    public boolean onCreate() {
        return false;
    }

    @Override // android.content.ContentProvider
    public Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        k.m(uri, "uri");
        return null;
    }

    @Override // android.content.ContentProvider
    public int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        k.m(uri, "uri");
        return -1;
    }
}

package com.samsung.android.rubin.sdk.module.odm;

import android.content.Context;
import cn.n;
import com.honeyspace.ui.common.parser.a;
import com.samsung.android.rubin.sdk.common.AppVersion;
import com.samsung.android.rubin.sdk.common.AppVersionKt;
import com.samsung.android.rubin.sdk.common.RunestoneModule;
import com.samsung.android.rubin.sdk.common.SupportedRunestoneApi;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.ApiResultNotAvailableException;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.generalpreference.GeneralPreferenceResultCode;
import com.samsung.android.rubin.sdk.util.HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1;
import dn.e;
import gi.k;
import java.lang.reflect.Constructor;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Iterator;
import java.util.List;
import java.util.TimeZone;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import k9.c;
import kotlin.jvm.internal.a0;
import mm.d;
import nm.j;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneOdmApi implements SupportedRunestoneApi {
    private final d injectCtx$delegate;
    private final d modules$delegate;
    private final RunestoneOdmModule odmModule;

    public RunestoneOdmApi(Context context) {
        Object next;
        Constructor<?>[] constructors;
        Constructor constructor;
        k.m(context, "ctx");
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        Context applicationContext = context.getApplicationContext();
        a.v(applicationContext, "null cannot be cast to non-null type kotlin.Any", Context.class, applicationContext);
        this.injectCtx$delegate = k.F(RunestoneOdmApi$special$$inlined$inject$1.INSTANCE);
        List<Class<? extends RunestoneOdmModule>> runestoneOdmModules = RunestoneOdmModuleKt.getRunestoneOdmModules();
        String strI = a.i((Context) getInjectCtx().mo181invoke());
        Object[] objArrCopyOf = Arrays.copyOf(new Object[0], 0);
        AppVersion appVersion = new AppVersion(strI);
        ArrayList arrayList = new ArrayList(n.u0(runestoneOdmModules, 10));
        Iterator<T> it = runestoneOdmModules.iterator();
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
            Object next2 = it2.next();
            if (((RunestoneModule) next2).getVersion().compareTo(appVersion) <= 0) {
                arrayList2.add(next2);
            }
        }
        Iterator it3 = arrayList2.iterator();
        if (it3.hasNext()) {
            next = it3.next();
            if (it3.hasNext()) {
                AppVersion version = ((RunestoneModule) next).getVersion();
                do {
                    Object next3 = it3.next();
                    AppVersion version2 = ((RunestoneModule) next3).getVersion();
                    if (version.compareTo(version2) < 0) {
                        next = next3;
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
        this.odmModule = (RunestoneOdmModule) (objNewInstance != null ? objNewInstance instanceof RunestoneOdmModule : true ? objNewInstance : null);
        this.modules$delegate = k.G(new RunestoneOdmApi$modules$2(this));
    }

    private final long endOfDay(int i6, int i10, int i11, TimeZone timeZone) {
        Calendar calendar = Calendar.getInstance(timeZone);
        calendar.set(1, i6);
        calendar.set(2, i10);
        calendar.set(5, i11);
        calendar.set(11, 23);
        calendar.set(12, 59);
        calendar.set(13, 59);
        calendar.set(14, 999);
        return calendar.getTimeInMillis();
    }

    private final um.a getInjectCtx() {
        return (um.a) this.injectCtx$delegate.getValue();
    }

    public static /* synthetic */ ApiResult getOdmResult$default(RunestoneOdmApi runestoneOdmApi, String str, int i6, int i10, int i11, TimeZone timeZone, int i12, Object obj) {
        if ((i12 & 16) != 0) {
            timeZone = TimeZone.getDefault();
            k.l(timeZone, "getDefault()");
        }
        return runestoneOdmApi.getOdmResult(str, i6, i10, i11, timeZone);
    }

    private final long startOfDay(int i6, int i10, int i11, TimeZone timeZone) {
        Calendar calendar = Calendar.getInstance(timeZone);
        calendar.set(1, i6);
        calendar.set(2, i10);
        calendar.set(5, i11);
        calendar.set(11, 0);
        calendar.set(12, 0);
        calendar.set(13, 0);
        calendar.set(14, 0);
        return calendar.getTimeInMillis();
    }

    public final ApiResult<List<RunestoneOdmResult>, CommonCode> getLatestOdmResult(String str) {
        Object next;
        String str2;
        Pattern patternCompile;
        k.m(str, "key");
        RunestoneOdmModule runestoneOdmModule = this.odmModule;
        CommonCode.Companion companion = CommonCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (runestoneOdmModule != null) {
                StackTraceElement[] stackTrace = Thread.currentThread().getStackTrace();
                k.l(stackTrace, "currentThread().stackTrace");
                ArrayList arrayList = new ArrayList(stackTrace.length);
                for (StackTraceElement stackTraceElement : stackTrace) {
                    arrayList.add(stackTraceElement.toString());
                }
                Iterator it = arrayList.iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                    str2 = (String) next;
                    k.l(str2, "stack");
                    patternCompile = Pattern.compile("\\.Runestone.+Api\\.");
                    k.l(patternCompile, "compile(pattern)");
                } while (!patternCompile.matcher(str2).find());
                String str3 = (String) next;
                if (str3 != null) {
                    Pattern patternCompile2 = Pattern.compile("\\.Runestone.+Api\\.([^kt].+)");
                    k.l(patternCompile2, "compile(pattern)");
                    Matcher matcher = patternCompile2.matcher(str3);
                    k.l(matcher, "nativePattern.matcher(input)");
                    e eVar = !matcher.find(0) ? null : new e(matcher, str3);
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(runestoneOdmModule.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<List<RunestoneOdmResult>, CommonCode> latestOdmResult = runestoneOdmModule.getLatestOdmResult(str);
                if (latestOdmResult != null) {
                    return latestOdmResult;
                }
            }
            return new ApiResult.ERROR(companion.getResultNotSupportedRunestoneVersion());
        } catch (ApiResultNotAvailableException e3) {
            InjectorKt.e(GeneralPreferenceResultCode.Companion.getLogger(), "Api result not available, " + e3.getMessage());
            return new ApiResult.ERROR(companion.getResultNotDefinedError());
        } catch (SecurityException unused) {
            return new ApiResult.ERROR(companion.getResultNotAllowedPackage());
        } catch (Exception e10) {
            InjectorKt.e(a.t(GeneralPreferenceResultCode.Companion, "Error occurred while using api"), c.S0(e10));
            return new ApiResult.ERROR(companion.getResultNotDefinedError());
        }
    }

    @Override // com.samsung.android.rubin.sdk.common.SupportedRunestoneApi
    public List<Object> getModules() {
        return (List) this.modules$delegate.getValue();
    }

    public final ApiResult<List<RunestoneOdmResult>, CommonCode> getOdmResult(String str, long j10, long j11) {
        Object next;
        String str2;
        Pattern patternCompile;
        k.m(str, "key");
        RunestoneOdmModule runestoneOdmModule = this.odmModule;
        CommonCode.Companion companion = CommonCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (runestoneOdmModule != null) {
                StackTraceElement[] stackTrace = Thread.currentThread().getStackTrace();
                k.l(stackTrace, "currentThread().stackTrace");
                ArrayList arrayList = new ArrayList(stackTrace.length);
                for (StackTraceElement stackTraceElement : stackTrace) {
                    arrayList.add(stackTraceElement.toString());
                }
                Iterator it = arrayList.iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                    str2 = (String) next;
                    k.l(str2, "stack");
                    patternCompile = Pattern.compile("\\.Runestone.+Api\\.");
                    k.l(patternCompile, "compile(pattern)");
                } while (!patternCompile.matcher(str2).find());
                String str3 = (String) next;
                if (str3 != null) {
                    Pattern patternCompile2 = Pattern.compile("\\.Runestone.+Api\\.([^kt].+)");
                    k.l(patternCompile2, "compile(pattern)");
                    Matcher matcher = patternCompile2.matcher(str3);
                    k.l(matcher, "nativePattern.matcher(input)");
                    e eVar = !matcher.find(0) ? null : new e(matcher, str3);
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(runestoneOdmModule.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<List<RunestoneOdmResult>, CommonCode> odmResult = runestoneOdmModule.getOdmResult(str, j10, j11);
                if (odmResult != null) {
                    return odmResult;
                }
            }
            return new ApiResult.ERROR(companion.getResultNotSupportedRunestoneVersion());
        } catch (ApiResultNotAvailableException e3) {
            InjectorKt.e(GeneralPreferenceResultCode.Companion.getLogger(), "Api result not available, " + e3.getMessage());
            return new ApiResult.ERROR(companion.getResultNotDefinedError());
        } catch (SecurityException unused) {
            return new ApiResult.ERROR(companion.getResultNotAllowedPackage());
        } catch (Exception e10) {
            InjectorKt.e(a.t(GeneralPreferenceResultCode.Companion, "Error occurred while using api"), c.S0(e10));
            return new ApiResult.ERROR(companion.getResultNotDefinedError());
        }
    }

    @Override // com.samsung.android.rubin.sdk.common.SupportedRunestoneApi
    public boolean isChinaSupported() {
        return SupportedRunestoneApi.DefaultImpls.isChinaSupported(this);
    }

    @Override // com.samsung.android.rubin.sdk.common.SupportedRunestoneApi
    public boolean isFeatureSupportDeviceRunestone() {
        return SupportedRunestoneApi.DefaultImpls.isFeatureSupportDeviceRunestone(this);
    }

    @Override // com.samsung.android.rubin.sdk.common.SupportedRunestoneApi
    public boolean isFullySupported() {
        return SupportedRunestoneApi.DefaultImpls.isFullySupported(this);
    }

    @Override // com.samsung.android.rubin.sdk.common.SupportedRunestoneApi
    public boolean isPartiallySupported() {
        return SupportedRunestoneApi.DefaultImpls.isPartiallySupported(this);
    }

    @Override // com.samsung.android.rubin.sdk.common.SupportedRunestoneApi
    public boolean isRunestoneLiteSupported() {
        return SupportedRunestoneApi.DefaultImpls.isRunestoneLiteSupported(this);
    }

    @Override // com.samsung.android.rubin.sdk.common.SupportedRunestoneApi
    public boolean isTurnedOn() {
        return SupportedRunestoneApi.DefaultImpls.isTurnedOn(this);
    }

    public static /* synthetic */ ApiResult getOdmResult$default(RunestoneOdmApi runestoneOdmApi, String str, int i6, int i10, int i11, int i12, int i13, int i14, TimeZone timeZone, int i15, Object obj) {
        TimeZone timeZone2;
        if ((i15 & 128) != 0) {
            TimeZone timeZone3 = TimeZone.getDefault();
            k.l(timeZone3, "getDefault()");
            timeZone2 = timeZone3;
        } else {
            timeZone2 = timeZone;
        }
        return runestoneOdmApi.getOdmResult(str, i6, i10, i11, i12, i13, i14, timeZone2);
    }

    public final ApiResult<List<RunestoneOdmResult>, CommonCode> getOdmResult(String str, int i6, int i10, int i11, TimeZone timeZone) {
        Object next;
        String str2;
        Pattern patternCompile;
        k.m(str, "key");
        k.m(timeZone, "timeZone");
        RunestoneOdmModule runestoneOdmModule = this.odmModule;
        CommonCode.Companion companion = CommonCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (runestoneOdmModule != null) {
                StackTraceElement[] stackTrace = Thread.currentThread().getStackTrace();
                k.l(stackTrace, "currentThread().stackTrace");
                ArrayList arrayList = new ArrayList(stackTrace.length);
                for (StackTraceElement stackTraceElement : stackTrace) {
                    arrayList.add(stackTraceElement.toString());
                }
                Iterator it = arrayList.iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                    str2 = (String) next;
                    k.l(str2, "stack");
                    patternCompile = Pattern.compile("\\.Runestone.+Api\\.");
                    k.l(patternCompile, "compile(pattern)");
                } while (!patternCompile.matcher(str2).find());
                String str3 = (String) next;
                if (str3 != null) {
                    Pattern patternCompile2 = Pattern.compile("\\.Runestone.+Api\\.([^kt].+)");
                    k.l(patternCompile2, "compile(pattern)");
                    Matcher matcher = patternCompile2.matcher(str3);
                    k.l(matcher, "nativePattern.matcher(input)");
                    e eVar = !matcher.find(0) ? null : new e(matcher, str3);
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(runestoneOdmModule.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<List<RunestoneOdmResult>, CommonCode> odmResult = runestoneOdmModule.getOdmResult(str, startOfDay(i6, i10, i11, timeZone), endOfDay(i6, i10, i11, timeZone));
                if (odmResult != null) {
                    return odmResult;
                }
            }
            return new ApiResult.ERROR(companion.getResultNotSupportedRunestoneVersion());
        } catch (ApiResultNotAvailableException e3) {
            InjectorKt.e(GeneralPreferenceResultCode.Companion.getLogger(), "Api result not available, " + e3.getMessage());
            return new ApiResult.ERROR(companion.getResultNotDefinedError());
        } catch (SecurityException unused) {
            return new ApiResult.ERROR(companion.getResultNotAllowedPackage());
        } catch (Exception e10) {
            InjectorKt.e(a.t(GeneralPreferenceResultCode.Companion, "Error occurred while using api"), c.S0(e10));
            return new ApiResult.ERROR(companion.getResultNotDefinedError());
        }
    }

    public final ApiResult<List<RunestoneOdmResult>, CommonCode> getOdmResult(String str, int i6, int i10, int i11, int i12, int i13, int i14, TimeZone timeZone) {
        Object next;
        String str2;
        Pattern patternCompile;
        k.m(str, "key");
        k.m(timeZone, "timeZone");
        RunestoneOdmModule runestoneOdmModule = this.odmModule;
        CommonCode.Companion companion = CommonCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (runestoneOdmModule != null) {
                StackTraceElement[] stackTrace = Thread.currentThread().getStackTrace();
                k.l(stackTrace, "currentThread().stackTrace");
                ArrayList arrayList = new ArrayList(stackTrace.length);
                for (StackTraceElement stackTraceElement : stackTrace) {
                    arrayList.add(stackTraceElement.toString());
                }
                Iterator it = arrayList.iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                    str2 = (String) next;
                    k.l(str2, "stack");
                    patternCompile = Pattern.compile("\\.Runestone.+Api\\.");
                    k.l(patternCompile, "compile(pattern)");
                } while (!patternCompile.matcher(str2).find());
                String str3 = (String) next;
                if (str3 != null) {
                    Pattern patternCompile2 = Pattern.compile("\\.Runestone.+Api\\.([^kt].+)");
                    k.l(patternCompile2, "compile(pattern)");
                    Matcher matcher = patternCompile2.matcher(str3);
                    k.l(matcher, "nativePattern.matcher(input)");
                    e eVar = !matcher.find(0) ? null : new e(matcher, str3);
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(runestoneOdmModule.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<List<RunestoneOdmResult>, CommonCode> odmResult = runestoneOdmModule.getOdmResult(str, startOfDay(i6, i10, i11, timeZone), endOfDay(i12, i13, i14, timeZone));
                if (odmResult != null) {
                    return odmResult;
                }
            }
            return new ApiResult.ERROR(companion.getResultNotSupportedRunestoneVersion());
        } catch (ApiResultNotAvailableException e3) {
            InjectorKt.e(GeneralPreferenceResultCode.Companion.getLogger(), "Api result not available, " + e3.getMessage());
            return new ApiResult.ERROR(companion.getResultNotDefinedError());
        } catch (SecurityException unused) {
            return new ApiResult.ERROR(companion.getResultNotAllowedPackage());
        } catch (Exception e10) {
            InjectorKt.e(a.t(GeneralPreferenceResultCode.Companion, "Error occurred while using api"), c.S0(e10));
            return new ApiResult.ERROR(companion.getResultNotDefinedError());
        }
    }
}

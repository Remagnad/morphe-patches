package com.samsung.android.rubin.sdk.module.inferenceengine.tpocontext;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import cn.n;
import com.honeyspace.ui.common.parser.a;
import com.samsung.android.rubin.sdk.common.AppVersion;
import com.samsung.android.rubin.sdk.common.AppVersionKt;
import com.samsung.android.rubin.sdk.common.RunestoneModule;
import com.samsung.android.rubin.sdk.common.SupportedRunestoneApi;
import com.samsung.android.rubin.sdk.common.TpoCategory;
import com.samsung.android.rubin.sdk.common.TpoSubCategory;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.ApiResultNotAvailableException;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.generalpreference.GeneralPreferenceResultCode;
import com.samsung.android.rubin.sdk.module.inferenceengine.tpocontext.model.TpoContextEvent;
import com.samsung.android.rubin.sdk.util.HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1;
import dn.e;
import gi.k;
import java.lang.reflect.Constructor;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import k9.c;
import kotlin.jvm.internal.a0;
import mm.d;
import nm.j;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneTpoContextApi implements SupportedRunestoneApi {
    private final d injectContext$delegate;
    private final d modules$delegate;
    private final TpoContextModule tpoContextModule;

    public RunestoneTpoContextApi(Context context) {
        Object next;
        Constructor<?>[] constructors;
        Constructor constructor;
        k.m(context, "ctx");
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        Context applicationContext = context.getApplicationContext();
        a.v(applicationContext, "null cannot be cast to non-null type kotlin.Any", Context.class, applicationContext);
        this.injectContext$delegate = k.F(RunestoneTpoContextApi$special$$inlined$inject$1.INSTANCE);
        List<Class<? extends TpoContextModule>> tpoContextModules = TpoContextModuleKt.getTpoContextModules();
        String strI = a.i((Context) getInjectContext().mo181invoke());
        Object[] objArrCopyOf = Arrays.copyOf(new Object[0], 0);
        AppVersion appVersion = new AppVersion(strI);
        ArrayList arrayList = new ArrayList(n.u0(tpoContextModules, 10));
        Iterator<T> it = tpoContextModules.iterator();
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
        this.tpoContextModule = (TpoContextModule) (objNewInstance != null ? objNewInstance instanceof TpoContextModule : true ? objNewInstance : null);
        this.modules$delegate = k.G(new RunestoneTpoContextApi$modules$2(this));
    }

    private final um.a getInjectContext() {
        return (um.a) this.injectContext$delegate.getValue();
    }

    public static /* synthetic */ ApiResult getTpoContextEvents$default(RunestoneTpoContextApi runestoneTpoContextApi, TpoCategory tpoCategory, TpoSubCategory tpoSubCategory, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            tpoCategory = null;
        }
        if ((i6 & 2) != 0) {
            tpoSubCategory = null;
        }
        return runestoneTpoContextApi.getTpoContextEvents(tpoCategory, tpoSubCategory);
    }

    public static /* synthetic */ ApiResult getTpoContextSnapshots$default(RunestoneTpoContextApi runestoneTpoContextApi, TpoCategory tpoCategory, TpoSubCategory tpoSubCategory, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            tpoCategory = null;
        }
        if ((i6 & 2) != 0) {
            tpoSubCategory = null;
        }
        return runestoneTpoContextApi.getTpoContextSnapshots(tpoCategory, tpoSubCategory);
    }

    @Override // com.samsung.android.rubin.sdk.common.SupportedRunestoneApi
    public List<Object> getModules() {
        return (List) this.modules$delegate.getValue();
    }

    public final ApiResult<List<TpoContextEvent>, CommonCode> getTpoContextEvents() {
        return getTpoContextEvents$default(this, null, null, 3, null);
    }

    public final ApiResult<List<TpoContextEvent>, CommonCode> getTpoContextSnapshots() {
        return getTpoContextSnapshots$default(this, null, null, 3, null);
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

    public final ApiResult<List<TpoContextEvent>, CommonCode> parseTpoSnapshot(Intent intent) {
        Object next;
        String str;
        Pattern patternCompile;
        TpoContextModule tpoContextModule = this.tpoContextModule;
        CommonCode.Companion companion = CommonCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (tpoContextModule != null) {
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
                    str = (String) next;
                    k.l(str, "stack");
                    patternCompile = Pattern.compile("\\.Runestone.+Api\\.");
                    k.l(patternCompile, "compile(pattern)");
                } while (!patternCompile.matcher(str).find());
                String str2 = (String) next;
                if (str2 != null) {
                    Pattern patternCompile2 = Pattern.compile("\\.Runestone.+Api\\.([^kt].+)");
                    k.l(patternCompile2, "compile(pattern)");
                    Matcher matcher = patternCompile2.matcher(str2);
                    k.l(matcher, "nativePattern.matcher(input)");
                    e eVar = !matcher.find(0) ? null : new e(matcher, str2);
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(tpoContextModule.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<List<TpoContextEvent>, CommonCode> tpoSnapshot = tpoContextModule.parseTpoSnapshot(intent);
                if (tpoSnapshot != null) {
                    return tpoSnapshot;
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

    public final ApiResult<BroadcastReceiver, CommonCode> registerTpoContextChangedReceiver(RunestoneTpoEventReceiver runestoneTpoEventReceiver) {
        Object next;
        String str;
        Pattern patternCompile;
        k.m(runestoneTpoEventReceiver, "onReceivedListener");
        TpoContextModule tpoContextModule = this.tpoContextModule;
        CommonCode.Companion companion = CommonCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (tpoContextModule != null) {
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
                    str = (String) next;
                    k.l(str, "stack");
                    patternCompile = Pattern.compile("\\.Runestone.+Api\\.");
                    k.l(patternCompile, "compile(pattern)");
                } while (!patternCompile.matcher(str).find());
                String str2 = (String) next;
                if (str2 != null) {
                    Pattern patternCompile2 = Pattern.compile("\\.Runestone.+Api\\.([^kt].+)");
                    k.l(patternCompile2, "compile(pattern)");
                    Matcher matcher = patternCompile2.matcher(str2);
                    k.l(matcher, "nativePattern.matcher(input)");
                    e eVar = !matcher.find(0) ? null : new e(matcher, str2);
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(tpoContextModule.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<BroadcastReceiver, CommonCode> apiResultRegisterListener = tpoContextModule.registerListener(new RunestoneTpoContextApi$registerTpoContextChangedReceiver$1$1(runestoneTpoEventReceiver));
                if (apiResultRegisterListener != null) {
                    return apiResultRegisterListener;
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

    public final ApiResult<List<TpoContextEvent>, CommonCode> getTpoContextEvents(TpoCategory tpoCategory) {
        return getTpoContextEvents$default(this, tpoCategory, null, 2, null);
    }

    public final ApiResult<List<TpoContextEvent>, CommonCode> getTpoContextSnapshots(TpoCategory tpoCategory) {
        return getTpoContextSnapshots$default(this, tpoCategory, null, 2, null);
    }

    public final ApiResult<List<TpoContextEvent>, CommonCode> getTpoContextEvents(TpoCategory tpoCategory, TpoSubCategory tpoSubCategory) {
        Object next;
        String str;
        Pattern patternCompile;
        TpoContextModule tpoContextModule = this.tpoContextModule;
        CommonCode.Companion companion = CommonCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (tpoContextModule != null) {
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
                    str = (String) next;
                    k.l(str, "stack");
                    patternCompile = Pattern.compile("\\.Runestone.+Api\\.");
                    k.l(patternCompile, "compile(pattern)");
                } while (!patternCompile.matcher(str).find());
                String str2 = (String) next;
                if (str2 != null) {
                    Pattern patternCompile2 = Pattern.compile("\\.Runestone.+Api\\.([^kt].+)");
                    k.l(patternCompile2, "compile(pattern)");
                    Matcher matcher = patternCompile2.matcher(str2);
                    k.l(matcher, "nativePattern.matcher(input)");
                    e eVar = !matcher.find(0) ? null : new e(matcher, str2);
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(tpoContextModule.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<List<TpoContextEvent>, CommonCode> tpoContextHistory = tpoContextModule.getTpoContextHistory(tpoCategory, tpoSubCategory);
                if (tpoContextHistory != null) {
                    return tpoContextHistory;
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

    public final ApiResult<List<TpoContextEvent>, CommonCode> getTpoContextSnapshots(TpoCategory tpoCategory, TpoSubCategory tpoSubCategory) {
        Object next;
        String str;
        Pattern patternCompile;
        TpoContextModule tpoContextModule = this.tpoContextModule;
        CommonCode.Companion companion = CommonCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (tpoContextModule != null) {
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
                    str = (String) next;
                    k.l(str, "stack");
                    patternCompile = Pattern.compile("\\.Runestone.+Api\\.");
                    k.l(patternCompile, "compile(pattern)");
                } while (!patternCompile.matcher(str).find());
                String str2 = (String) next;
                if (str2 != null) {
                    Pattern patternCompile2 = Pattern.compile("\\.Runestone.+Api\\.([^kt].+)");
                    k.l(patternCompile2, "compile(pattern)");
                    Matcher matcher = patternCompile2.matcher(str2);
                    k.l(matcher, "nativePattern.matcher(input)");
                    e eVar = !matcher.find(0) ? null : new e(matcher, str2);
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(tpoContextModule.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<List<TpoContextEvent>, CommonCode> tpoContextSnapshots = tpoContextModule.getTpoContextSnapshots(tpoCategory, tpoSubCategory);
                if (tpoContextSnapshots != null) {
                    return tpoContextSnapshots;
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

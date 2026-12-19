package com.samsung.android.rubin.sdk.module.inferenceengine.preferred;

import android.content.BroadcastReceiver;
import android.content.Context;
import cn.n;
import com.honeyspace.ui.common.parser.a;
import com.samsung.android.rubin.sdk.common.AppVersion;
import com.samsung.android.rubin.sdk.common.AppVersionKt;
import com.samsung.android.rubin.sdk.common.OnRunestoneEventReceiver;
import com.samsung.android.rubin.sdk.common.RunestoneModule;
import com.samsung.android.rubin.sdk.common.SupportedRunestoneApi;
import com.samsung.android.rubin.sdk.common.TpoContext;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.ApiResultNotAvailableException;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.generalpreference.GeneralPreferenceResultCode;
import com.samsung.android.rubin.sdk.module.inferenceengine.preferred.contacts.PreferredContactsModule;
import com.samsung.android.rubin.sdk.module.inferenceengine.preferred.contacts.PreferredContactsModuleKt;
import com.samsung.android.rubin.sdk.module.inferenceengine.preferred.model.PreferredContact;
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
public final class RunestonePreferredContactsApi implements SupportedRunestoneApi {
    private final d injectContext$delegate;
    private final d modules$delegate;
    private final PreferredContactsModule preferredContactsModule;

    public RunestonePreferredContactsApi(Context context) {
        Object next;
        Constructor<?>[] constructors;
        Constructor constructor;
        k.m(context, "ctx");
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        Context applicationContext = context.getApplicationContext();
        a.v(applicationContext, "null cannot be cast to non-null type kotlin.Any", Context.class, applicationContext);
        this.injectContext$delegate = k.F(RunestonePreferredContactsApi$special$$inlined$inject$1.INSTANCE);
        List<Class<? extends PreferredContactsModule>> preferredContactsModules = PreferredContactsModuleKt.getPreferredContactsModules();
        String strI = a.i((Context) getInjectContext().mo181invoke());
        Object[] objArrCopyOf = Arrays.copyOf(new Object[0], 0);
        AppVersion appVersion = new AppVersion(strI);
        ArrayList arrayList = new ArrayList(n.u0(preferredContactsModules, 10));
        Iterator<T> it = preferredContactsModules.iterator();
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
        this.preferredContactsModule = (PreferredContactsModule) (objNewInstance != null ? objNewInstance instanceof PreferredContactsModule : true ? objNewInstance : null);
        this.modules$delegate = k.G(new RunestonePreferredContactsApi$modules$2(this));
    }

    private final um.a getInjectContext() {
        return (um.a) this.injectContext$delegate.getValue();
    }

    @Override // com.samsung.android.rubin.sdk.common.SupportedRunestoneApi
    public List<Object> getModules() {
        return (List) this.modules$delegate.getValue();
    }

    public final ApiResult<List<PreferredContact>, CommonCode> getPreferredContacts() {
        Object next;
        String str;
        Pattern patternCompile;
        PreferredContactsModule preferredContactsModule = this.preferredContactsModule;
        CommonCode.Companion companion = CommonCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (preferredContactsModule != null) {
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
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(preferredContactsModule.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<List<PreferredContact>, CommonCode> preferredContacts = preferredContactsModule.getPreferredContacts();
                if (preferredContacts != null) {
                    return preferredContacts;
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

    public final ApiResult<List<PreferredContact>, CommonCode> getPreferredContactsByContactId(long j10) {
        Object next;
        String str;
        Pattern patternCompile;
        PreferredContactsModule preferredContactsModule = this.preferredContactsModule;
        CommonCode.Companion companion = CommonCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (preferredContactsModule != null) {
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
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(preferredContactsModule.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<List<PreferredContact>, CommonCode> preferredContactsByContactId = preferredContactsModule.getPreferredContactsByContactId(j10);
                if (preferredContactsByContactId != null) {
                    return preferredContactsByContactId;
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

    public final ApiResult<List<PreferredContact>, CommonCode> getPreferredContactsByRecommendation(String[] strArr) {
        Object next;
        String str;
        Pattern patternCompile;
        k.m(strArr, "contactNumbers");
        PreferredContactsModule preferredContactsModule = this.preferredContactsModule;
        CommonCode.Companion companion = CommonCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (preferredContactsModule != null) {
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
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(preferredContactsModule.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<List<PreferredContact>, CommonCode> preferredContactsByRecommendation = preferredContactsModule.getPreferredContactsByRecommendation(strArr);
                if (preferredContactsByRecommendation != null) {
                    return preferredContactsByRecommendation;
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

    public final ApiResult<List<PreferredContact>, CommonCode> getPreferredContactsForAllConditions() {
        Object next;
        String str;
        Pattern patternCompile;
        PreferredContactsModule preferredContactsModule = this.preferredContactsModule;
        CommonCode.Companion companion = CommonCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (preferredContactsModule != null) {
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
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(preferredContactsModule.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<List<PreferredContact>, CommonCode> preferredContactsForAllConditions = preferredContactsModule.getPreferredContactsForAllConditions();
                if (preferredContactsForAllConditions != null) {
                    return preferredContactsForAllConditions;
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

    public final ApiResult<List<PreferredContact>, CommonCode> getPreferredContactsForTimeRange(long j10) {
        Object next;
        String str;
        Pattern patternCompile;
        PreferredContactsModule preferredContactsModule = this.preferredContactsModule;
        CommonCode.Companion companion = CommonCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (preferredContactsModule != null) {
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
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(preferredContactsModule.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<List<PreferredContact>, CommonCode> preferredContactsForTimeRange = preferredContactsModule.getPreferredContactsForTimeRange(j10);
                if (preferredContactsForTimeRange != null) {
                    return preferredContactsForTimeRange;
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

    public final ApiResult<List<PreferredContact>, CommonCode> getPreferredContactsForTpoContext(TpoContext tpoContext) {
        Object next;
        String str;
        Pattern patternCompile;
        k.m(tpoContext, "tpoContext");
        PreferredContactsModule preferredContactsModule = this.preferredContactsModule;
        CommonCode.Companion companion = CommonCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (preferredContactsModule != null) {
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
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(preferredContactsModule.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<List<PreferredContact>, CommonCode> preferredContactsForTpoContext = preferredContactsModule.getPreferredContactsForTpoContext(tpoContext);
                if (preferredContactsForTpoContext != null) {
                    return preferredContactsForTpoContext;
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

    public final ApiResult<BroadcastReceiver, CommonCode> registerPreferredContactsReceiver(OnRunestoneEventReceiver onRunestoneEventReceiver) {
        Object next;
        String str;
        Pattern patternCompile;
        k.m(onRunestoneEventReceiver, "onReceivedListener");
        PreferredContactsModule preferredContactsModule = this.preferredContactsModule;
        CommonCode.Companion companion = CommonCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (preferredContactsModule != null) {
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
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(preferredContactsModule.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<BroadcastReceiver, CommonCode> apiResultRegisterListener = preferredContactsModule.registerListener(new RunestonePreferredContactsApi$registerPreferredContactsReceiver$1$1(onRunestoneEventReceiver));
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
}

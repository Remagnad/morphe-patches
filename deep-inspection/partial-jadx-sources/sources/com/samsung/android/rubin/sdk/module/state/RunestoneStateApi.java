package com.samsung.android.rubin.sdk.module.state;

import android.content.Context;
import com.honeyspace.ui.common.parser.a;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.ApiResultKt;
import com.samsung.android.rubin.sdk.common.result.ApiResultNotAvailableException;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.generalpreference.GeneralPreferenceResultCode;
import com.samsung.android.rubin.sdk.module.state.model.RunestoneAdditionalState;
import com.samsung.android.rubin.sdk.module.state.model.RunestoneOperationMode;
import com.samsung.android.rubin.sdk.module.state.model.RunestoneState;
import com.samsung.android.rubin.sdk.module.state.observer.StateListener;
import com.samsung.android.rubin.sdk.module.state.observer.StateObserver;
import com.samsung.android.rubin.sdk.module.state.provider.RunestoneStateModule;
import com.samsung.android.rubin.sdk.util.HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1;
import dn.e;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import k9.c;
import kotlin.jvm.internal.a0;
import mm.d;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneStateApi {
    private final d injectCtx$delegate;
    private final d runestoneStateModule$delegate;
    private final d stateObserver$delegate;

    public RunestoneStateApi(Context context) {
        k.m(context, "ctx");
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        Context applicationContext = context.getApplicationContext();
        a.v(applicationContext, "null cannot be cast to non-null type kotlin.Any", Context.class, applicationContext);
        this.injectCtx$delegate = k.F(RunestoneStateApi$special$$inlined$inject$1.INSTANCE);
        this.stateObserver$delegate = k.G(new RunestoneStateApi$stateObserver$2(this));
        this.runestoneStateModule$delegate = k.G(new RunestoneStateApi$runestoneStateModule$2(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final um.a getInjectCtx() {
        return (um.a) this.injectCtx$delegate.getValue();
    }

    private final RunestoneStateModule getRunestoneStateModule() {
        return (RunestoneStateModule) this.runestoneStateModule$delegate.getValue();
    }

    private final StateObserver getStateObserver() {
        return (StateObserver) this.stateObserver$delegate.getValue();
    }

    public final ApiResult<RunestoneAdditionalState, CommonCode> getRunestoneAdditionalState$sdk_release() {
        Object next;
        String str;
        Pattern patternCompile;
        RunestoneStateModule runestoneStateModule = getRunestoneStateModule();
        CommonCode.Companion companion = CommonCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (runestoneStateModule != null) {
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
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(runestoneStateModule.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<RunestoneAdditionalState, CommonCode> additionalRunestoneState = runestoneStateModule.getAdditionalRunestoneState();
                if (additionalRunestoneState != null) {
                    return additionalRunestoneState;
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

    public final ApiResult<RunestoneOperationMode, CommonCode> getRunestoneOperationMode() {
        Object next;
        String str;
        Pattern patternCompile;
        RunestoneStateModule runestoneStateModule = getRunestoneStateModule();
        CommonCode.Companion companion = CommonCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (runestoneStateModule != null) {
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
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(runestoneStateModule.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<RunestoneOperationMode, CommonCode> runestoneOperationMode = runestoneStateModule.getRunestoneOperationMode();
                if (runestoneOperationMode != null) {
                    return runestoneOperationMode;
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

    public final ApiResult<RunestoneState, CommonCode> getRunestoneState() {
        Object next;
        String str;
        Pattern patternCompile;
        RunestoneStateModule runestoneStateModule = getRunestoneStateModule();
        CommonCode.Companion companion = CommonCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (runestoneStateModule != null) {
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
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(runestoneStateModule.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<RunestoneState, CommonCode> runestoneState = runestoneStateModule.getRunestoneState();
                if (runestoneState != null) {
                    return runestoneState;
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

    public final ApiResult<Boolean, CommonCode> isRunestoneAvailable() {
        Object next;
        String str;
        Pattern patternCompile;
        RunestoneStateModule runestoneStateModule = getRunestoneStateModule();
        CommonCode.Companion companion = CommonCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (runestoneStateModule != null) {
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
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(runestoneStateModule.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<Boolean, CommonCode> apiResultIsRunestoneAvailable = runestoneStateModule.isRunestoneAvailable();
                if (apiResultIsRunestoneAvailable != null) {
                    return apiResultIsRunestoneAvailable;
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

    public final ApiResult<n, CommonCode> registerIcsObserver(StateListener stateListener) {
        ApiResult<n, CommonCode> apiResultRegisterListener;
        k.m(stateListener, "listener");
        StateObserver stateObserver = getStateObserver();
        return (stateObserver == null || (apiResultRegisterListener = stateObserver.registerListener(stateListener)) == null) ? ApiResultKt.notSupportedError(CommonCode.Companion) : apiResultRegisterListener;
    }

    public final ApiResult<n, CommonCode> unregisterIcsObserver(StateListener stateListener) {
        ApiResult<n, CommonCode> apiResultUnregisterListener;
        k.m(stateListener, "listener");
        StateObserver stateObserver = getStateObserver();
        return (stateObserver == null || (apiResultUnregisterListener = stateObserver.unregisterListener(stateListener)) == null) ? ApiResultKt.notSupportedError(CommonCode.Companion) : apiResultUnregisterListener;
    }
}

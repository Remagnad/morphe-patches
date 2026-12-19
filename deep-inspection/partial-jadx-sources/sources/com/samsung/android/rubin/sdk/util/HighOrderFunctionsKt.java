package com.samsung.android.rubin.sdk.util;

import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.ApiResultListener;
import com.samsung.android.rubin.sdk.common.result.ApiResultNotAvailableException;
import com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.generalpreference.GeneralPreferenceResultCode;
import dn.d;
import dn.e;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import kotlin.jvm.internal.a0;
import um.a;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class HighOrderFunctionsKt {
    public static final <ResponseData, ResultCode> void notifyListener(ApiResult<ResponseData, ResultCode> apiResult, ApiResultListener<ResponseData, ResultCode> apiResultListener) {
        k.m(apiResult, "<this>");
        k.m(apiResultListener, "listener");
        if (apiResult instanceof ApiResult.SUCCESS) {
            apiResultListener.onSuccess((ApiResult.SUCCESS) apiResult);
        } else if (apiResult instanceof ApiResult.ERROR) {
            apiResultListener.onError((ApiResult.ERROR) apiResult);
        }
    }

    public static final <T> T retry(int i6, a aVar, c cVar) {
        k.m(aVar, "task");
        k.m(cVar, "onError");
        int i10 = 1;
        if (1 > i6) {
            return null;
        }
        while (true) {
            try {
                return (T) aVar.mo181invoke();
            } catch (Exception e3) {
                if (i10 == i6) {
                    return (T) cVar.invoke(e3);
                }
                if (i10 == i6) {
                    return null;
                }
                i10++;
            }
        }
    }

    public static /* synthetic */ Object retry$default(int i6, a aVar, c cVar, int i10, Object obj) {
        int i11 = 1;
        if ((i10 & 1) != 0) {
            i6 = 3;
        }
        k.m(aVar, "task");
        k.m(cVar, "onError");
        if (1 > i6) {
            return null;
        }
        while (true) {
            try {
                return aVar.mo181invoke();
            } catch (Exception e3) {
                if (i11 == i6) {
                    return cVar.invoke(e3);
                }
                if (i11 == i6) {
                    return null;
                }
                i11++;
            }
        }
    }

    public static final <ReturnType, ModuleType, ResultCodeType> ApiResult<ReturnType, ResultCodeType> withCheckRunestonePrecondition(ModuleType moduletype, RunestoneApiResultCode<ResultCodeType> runestoneApiResultCode, c cVar) {
        Object next;
        String str;
        Pattern patternCompile;
        k.m(runestoneApiResultCode, "runestoneResultCode");
        k.m(cVar, "task");
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (moduletype != null) {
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
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(moduletype.getClass()).b() + " -> " + (eVar != null ? (String) ((d) eVar.a()).get(1) : null));
                }
                ApiResult<ReturnType, ResultCodeType> apiResult = (ApiResult) cVar.invoke(moduletype);
                if (apiResult != null) {
                    return apiResult;
                }
            }
            return new ApiResult.ERROR(runestoneApiResultCode.getResultNotSupportedRunestoneVersion());
        } catch (ApiResultNotAvailableException e3) {
            InjectorKt.e(GeneralPreferenceResultCode.Companion.getLogger(), "Api result not available, " + e3.getMessage());
            return new ApiResult.ERROR(runestoneApiResultCode.getResultNotDefinedError());
        } catch (SecurityException unused) {
            return new ApiResult.ERROR(runestoneApiResultCode.getResultNotAllowedPackage());
        } catch (Exception e10) {
            InjectorKt.e(com.honeyspace.ui.common.parser.a.t(GeneralPreferenceResultCode.Companion, "Error occurred while using api"), k9.c.S0(e10));
            return new ApiResult.ERROR(runestoneApiResultCode.getResultNotDefinedError());
        }
    }
}

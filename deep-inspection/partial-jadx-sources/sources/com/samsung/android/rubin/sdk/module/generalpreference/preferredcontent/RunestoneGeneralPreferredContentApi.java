package com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent;

import android.content.Context;
import com.samsung.android.rubin.sdk.common.AppVersion;
import com.samsung.android.rubin.sdk.common.AppVersionKt;
import com.samsung.android.rubin.sdk.common.RunestoneModule;
import com.samsung.android.rubin.sdk.common.SupportedRunestoneApi;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.ApiResultListener;
import com.samsung.android.rubin.sdk.common.result.ApiResultNotAvailableException;
import com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.generalpreference.GeneralPreferenceResultCode;
import com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.analysis.GeneralPreferredContentAnalysis;
import com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.analysis.GeneralPreferredContentAnalysisKt;
import com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.count.GeneralPreferredContentCount;
import com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.count.GeneralPreferredContentCountKt;
import com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.deletion.GeneralPreferredContentDeletion;
import com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.deletion.GeneralPreferredContentDeletionKt;
import com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.insertion.GeneralPreferredContentInsertion;
import com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.insertion.GeneralPreferredContentInsertionKt;
import com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.model.GeneralPreferredContent;
import com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.model.GeneralPreferredContentLog;
import com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.preference.GeneralPreferredContentPreference;
import com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.preference.GeneralPreferredContentPreferenceKt;
import com.samsung.android.rubin.sdk.module.odm.OdmProviderContract;
import com.samsung.android.rubin.sdk.util.HighOrderFunctionsKt;
import com.samsung.android.rubin.sdk.util.HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1;
import gi.k;
import java.lang.reflect.Constructor;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import k9.c;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.a0;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CompletableJob;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;
import mm.d;
import mm.n;
import nm.j;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneGeneralPreferredContentApi implements SupportedRunestoneApi {
    private final GeneralPreferredContentAnalysis analysisModule;
    private final CoroutineScope coroutineScope;
    private final GeneralPreferredContentCount countModule;
    private final GeneralPreferredContentDeletion deletionModule;
    private final GeneralPreferredContentInsertion insertionModule;
    private final d modules$delegate;
    private final CompletableJob pendingJobs;
    private final GeneralPreferredContentPreference preferenceModule;

    /* JADX INFO: renamed from: com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.RunestoneGeneralPreferredContentApi$analyzeGeneralPreferredContent$2, reason: invalid class name */
    @DebugMetadata(c = "com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.RunestoneGeneralPreferredContentApi$analyzeGeneralPreferredContent$2", f = "RunestoneGeneralPreferredContentApi.kt", i = {0}, l = {160}, m = "invokeSuspend", n = {"runestoneResultCode$iv"}, s = {"L$0"})
    public static final class AnonymousClass2 extends SuspendLambda implements e {
        final /* synthetic */ ApiResultListener<n, GeneralPreferenceResultCode> $listener;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(ApiResultListener<n, GeneralPreferenceResultCode> apiResultListener, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$listener = apiResultListener;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return RunestoneGeneralPreferredContentApi.this.new AnonymousClass2(this.$listener, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            RunestoneApiResultCode runestoneApiResultCode;
            RunestoneApiResultCode runestoneApiResultCode2;
            Object next;
            String str;
            Pattern patternCompile;
            ApiResult error;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                GeneralPreferredContentAnalysis generalPreferredContentAnalysis = RunestoneGeneralPreferredContentApi.this.analysisModule;
                runestoneApiResultCode = GeneralPreferenceResultCode.Companion;
                try {
                    RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
                    HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
                    if (generalPreferredContentAnalysis != null) {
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
                            dn.e eVar = !matcher.find(0) ? null : new dn.e(matcher, str2);
                            InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(generalPreferredContentAnalysis.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                        }
                        this.L$0 = runestoneApiResultCode;
                        this.label = 1;
                        obj = generalPreferredContentAnalysis.analyzeAsynchronous(this);
                        if (obj == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        runestoneApiResultCode2 = runestoneApiResultCode;
                    } else {
                        runestoneApiResultCode2 = runestoneApiResultCode;
                    }
                    error = new ApiResult.ERROR(runestoneApiResultCode2.getResultNotSupportedRunestoneVersion());
                } catch (ApiResultNotAvailableException e3) {
                    e = e3;
                    InjectorKt.e(GeneralPreferenceResultCode.Companion.getLogger(), "Api result not available, " + e.getMessage());
                    error = new ApiResult.ERROR(runestoneApiResultCode.getResultNotDefinedError());
                } catch (SecurityException unused) {
                    runestoneApiResultCode2 = runestoneApiResultCode;
                    error = new ApiResult.ERROR(runestoneApiResultCode2.getResultNotAllowedPackage());
                } catch (Exception e10) {
                    e = e10;
                    InjectorKt.e(com.honeyspace.ui.common.parser.a.t(GeneralPreferenceResultCode.Companion, "Error occurred while using api"), c.S0(e));
                    error = new ApiResult.ERROR(runestoneApiResultCode.getResultNotDefinedError());
                }
                HighOrderFunctionsKt.notifyListener(error, this.$listener);
                return n.f17980a;
            }
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            runestoneApiResultCode2 = (RunestoneApiResultCode) this.L$0;
            try {
                a.l0(obj);
            } catch (ApiResultNotAvailableException e11) {
                e = e11;
                runestoneApiResultCode = runestoneApiResultCode2;
                InjectorKt.e(GeneralPreferenceResultCode.Companion.getLogger(), "Api result not available, " + e.getMessage());
                error = new ApiResult.ERROR(runestoneApiResultCode.getResultNotDefinedError());
            } catch (SecurityException unused2) {
                error = new ApiResult.ERROR(runestoneApiResultCode2.getResultNotAllowedPackage());
            } catch (Exception e12) {
                e = e12;
                runestoneApiResultCode = runestoneApiResultCode2;
                InjectorKt.e(com.honeyspace.ui.common.parser.a.t(GeneralPreferenceResultCode.Companion, "Error occurred while using api"), c.S0(e));
                error = new ApiResult.ERROR(runestoneApiResultCode.getResultNotDefinedError());
            }
            error = (ApiResult) obj;
            if (error == null) {
                error = new ApiResult.ERROR(runestoneApiResultCode2.getResultNotSupportedRunestoneVersion());
            }
            HighOrderFunctionsKt.notifyListener(error, this.$listener);
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public RunestoneGeneralPreferredContentApi(String str, Context context) {
        Object next;
        Object next2;
        Object next3;
        Object next4;
        Object next5;
        Constructor<?>[] constructors;
        Constructor constructor;
        Constructor<?>[] constructors2;
        Constructor constructor2;
        Constructor<?>[] constructors3;
        Constructor constructor3;
        Constructor<?>[] constructors4;
        Constructor constructor4;
        Constructor<?>[] constructors5;
        Constructor constructor5;
        k.m(str, OdmProviderContract.PATH_ODM_MODEL);
        k.m(context, "context");
        this.pendingJobs = SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null);
        this.coroutineScope = CoroutineScopeKt.CoroutineScope(getCoroutineContext());
        List<Class<? extends GeneralPreferredContentInsertion>> insertionModules = GeneralPreferredContentInsertionKt.getInsertionModules();
        String strI = com.honeyspace.ui.common.parser.a.i(context);
        Object[] objArrCopyOf = Arrays.copyOf(new Object[]{str}, 1);
        AppVersion appVersion = new AppVersion(strI);
        ArrayList arrayList = new ArrayList(cn.n.u0(insertionModules, 10));
        Iterator<T> it = insertionModules.iterator();
        while (it.hasNext()) {
            Class cls = (Class) it.next();
            AppVersion runestoneVersion = AppVersionKt.getRunestoneVersion(cls);
            if (runestoneVersion == null) {
                runestoneVersion = AppVersionKt.getUNKNOWN_VERSION();
            }
            arrayList.add(new RunestoneModule(cls, runestoneVersion));
        }
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (((RunestoneModule) obj).getVersion().compareTo(appVersion) <= 0) {
                arrayList2.add(obj);
            }
        }
        Iterator it2 = arrayList2.iterator();
        if (it2.hasNext()) {
            next = it2.next();
            if (it2.hasNext()) {
                AppVersion version = ((RunestoneModule) next).getVersion();
                do {
                    Object next6 = it2.next();
                    AppVersion version2 = ((RunestoneModule) next6).getVersion();
                    if (version.compareTo(version2) < 0) {
                        next = next6;
                        version = version2;
                    }
                } while (it2.hasNext());
            }
        } else {
            next = null;
        }
        RunestoneModule runestoneModule = (RunestoneModule) next;
        Class<?> clazz = runestoneModule != null ? runestoneModule.getClazz() : null;
        Object objNewInstance = (clazz == null || (constructors5 = clazz.getConstructors()) == null || (constructor5 = (Constructor) j.f1(constructors5)) == null) ? null : constructor5.newInstance(Arrays.copyOf(objArrCopyOf, objArrCopyOf.length));
        this.insertionModule = (GeneralPreferredContentInsertion) (objNewInstance != null ? objNewInstance instanceof GeneralPreferredContentInsertion : true ? objNewInstance : null);
        List<Class<? extends GeneralPreferredContentAnalysis>> analysisModules = GeneralPreferredContentAnalysisKt.getAnalysisModules();
        String strI2 = com.honeyspace.ui.common.parser.a.i(context);
        Object[] objArrCopyOf2 = Arrays.copyOf(new Object[]{str}, 1);
        AppVersion appVersion2 = new AppVersion(strI2);
        ArrayList arrayList3 = new ArrayList(cn.n.u0(analysisModules, 10));
        Iterator<T> it3 = analysisModules.iterator();
        while (it3.hasNext()) {
            Class cls2 = (Class) it3.next();
            AppVersion runestoneVersion2 = AppVersionKt.getRunestoneVersion(cls2);
            if (runestoneVersion2 == null) {
                runestoneVersion2 = AppVersionKt.getUNKNOWN_VERSION();
            }
            arrayList3.add(new RunestoneModule(cls2, runestoneVersion2));
        }
        ArrayList arrayList4 = new ArrayList();
        for (Object obj2 : arrayList3) {
            if (((RunestoneModule) obj2).getVersion().compareTo(appVersion2) <= 0) {
                arrayList4.add(obj2);
            }
        }
        Iterator it4 = arrayList4.iterator();
        if (it4.hasNext()) {
            next2 = it4.next();
            if (it4.hasNext()) {
                AppVersion version3 = ((RunestoneModule) next2).getVersion();
                do {
                    Object next7 = it4.next();
                    AppVersion version4 = ((RunestoneModule) next7).getVersion();
                    if (version3.compareTo(version4) < 0) {
                        next2 = next7;
                        version3 = version4;
                    }
                } while (it4.hasNext());
            }
        } else {
            next2 = null;
        }
        RunestoneModule runestoneModule2 = (RunestoneModule) next2;
        Class<?> clazz2 = runestoneModule2 != null ? runestoneModule2.getClazz() : null;
        Object objNewInstance2 = (clazz2 == null || (constructors4 = clazz2.getConstructors()) == null || (constructor4 = (Constructor) j.f1(constructors4)) == null) ? null : constructor4.newInstance(Arrays.copyOf(objArrCopyOf2, objArrCopyOf2.length));
        this.analysisModule = (GeneralPreferredContentAnalysis) (objNewInstance2 != null ? objNewInstance2 instanceof GeneralPreferredContentAnalysis : true ? objNewInstance2 : null);
        List<Class<? extends GeneralPreferredContentPreference>> preferenceModules = GeneralPreferredContentPreferenceKt.getPreferenceModules();
        String strI3 = com.honeyspace.ui.common.parser.a.i(context);
        Object[] objArrCopyOf3 = Arrays.copyOf(new Object[]{str}, 1);
        AppVersion appVersion3 = new AppVersion(strI3);
        ArrayList arrayList5 = new ArrayList(cn.n.u0(preferenceModules, 10));
        Iterator<T> it5 = preferenceModules.iterator();
        while (it5.hasNext()) {
            Class cls3 = (Class) it5.next();
            AppVersion runestoneVersion3 = AppVersionKt.getRunestoneVersion(cls3);
            if (runestoneVersion3 == null) {
                runestoneVersion3 = AppVersionKt.getUNKNOWN_VERSION();
            }
            arrayList5.add(new RunestoneModule(cls3, runestoneVersion3));
        }
        ArrayList arrayList6 = new ArrayList();
        for (Object obj3 : arrayList5) {
            if (((RunestoneModule) obj3).getVersion().compareTo(appVersion3) <= 0) {
                arrayList6.add(obj3);
            }
        }
        Iterator it6 = arrayList6.iterator();
        if (it6.hasNext()) {
            next3 = it6.next();
            if (it6.hasNext()) {
                AppVersion version5 = ((RunestoneModule) next3).getVersion();
                do {
                    Object next8 = it6.next();
                    AppVersion version6 = ((RunestoneModule) next8).getVersion();
                    if (version5.compareTo(version6) < 0) {
                        next3 = next8;
                        version5 = version6;
                    }
                } while (it6.hasNext());
            }
        } else {
            next3 = null;
        }
        RunestoneModule runestoneModule3 = (RunestoneModule) next3;
        Class<?> clazz3 = runestoneModule3 != null ? runestoneModule3.getClazz() : null;
        Object objNewInstance3 = (clazz3 == null || (constructors3 = clazz3.getConstructors()) == null || (constructor3 = (Constructor) j.f1(constructors3)) == null) ? null : constructor3.newInstance(Arrays.copyOf(objArrCopyOf3, objArrCopyOf3.length));
        this.preferenceModule = (GeneralPreferredContentPreference) (objNewInstance3 != null ? objNewInstance3 instanceof GeneralPreferredContentPreference : true ? objNewInstance3 : null);
        List<Class<? extends GeneralPreferredContentCount>> countModules = GeneralPreferredContentCountKt.getCountModules();
        String strI4 = com.honeyspace.ui.common.parser.a.i(context);
        Object[] objArrCopyOf4 = Arrays.copyOf(new Object[]{str}, 1);
        AppVersion appVersion4 = new AppVersion(strI4);
        ArrayList arrayList7 = new ArrayList(cn.n.u0(countModules, 10));
        Iterator<T> it7 = countModules.iterator();
        while (it7.hasNext()) {
            Class cls4 = (Class) it7.next();
            AppVersion runestoneVersion4 = AppVersionKt.getRunestoneVersion(cls4);
            if (runestoneVersion4 == null) {
                runestoneVersion4 = AppVersionKt.getUNKNOWN_VERSION();
            }
            arrayList7.add(new RunestoneModule(cls4, runestoneVersion4));
        }
        ArrayList arrayList8 = new ArrayList();
        for (Object obj4 : arrayList7) {
            if (((RunestoneModule) obj4).getVersion().compareTo(appVersion4) <= 0) {
                arrayList8.add(obj4);
            }
        }
        Iterator it8 = arrayList8.iterator();
        if (it8.hasNext()) {
            next4 = it8.next();
            if (it8.hasNext()) {
                AppVersion version7 = ((RunestoneModule) next4).getVersion();
                do {
                    Object next9 = it8.next();
                    AppVersion version8 = ((RunestoneModule) next9).getVersion();
                    if (version7.compareTo(version8) < 0) {
                        next4 = next9;
                        version7 = version8;
                    }
                } while (it8.hasNext());
            }
        } else {
            next4 = null;
        }
        RunestoneModule runestoneModule4 = (RunestoneModule) next4;
        Class<?> clazz4 = runestoneModule4 != null ? runestoneModule4.getClazz() : null;
        Object objNewInstance4 = (clazz4 == null || (constructors2 = clazz4.getConstructors()) == null || (constructor2 = (Constructor) j.f1(constructors2)) == null) ? null : constructor2.newInstance(Arrays.copyOf(objArrCopyOf4, objArrCopyOf4.length));
        this.countModule = (GeneralPreferredContentCount) (objNewInstance4 != null ? objNewInstance4 instanceof GeneralPreferredContentCount : true ? objNewInstance4 : null);
        List<Class<? extends GeneralPreferredContentDeletion>> deleteModules = GeneralPreferredContentDeletionKt.getDeleteModules();
        Object[] objArr = {str};
        String strI5 = com.honeyspace.ui.common.parser.a.i(context);
        Object[] objArrCopyOf5 = Arrays.copyOf(objArr, 1);
        AppVersion appVersion5 = new AppVersion(strI5);
        ArrayList arrayList9 = new ArrayList(cn.n.u0(deleteModules, 10));
        Iterator<T> it9 = deleteModules.iterator();
        while (it9.hasNext()) {
            Class cls5 = (Class) it9.next();
            AppVersion runestoneVersion5 = AppVersionKt.getRunestoneVersion(cls5);
            if (runestoneVersion5 == null) {
                runestoneVersion5 = AppVersionKt.getUNKNOWN_VERSION();
            }
            arrayList9.add(new RunestoneModule(cls5, runestoneVersion5));
        }
        ArrayList arrayList10 = new ArrayList();
        for (Object obj5 : arrayList9) {
            if (((RunestoneModule) obj5).getVersion().compareTo(appVersion5) <= 0) {
                arrayList10.add(obj5);
            }
        }
        Iterator it10 = arrayList10.iterator();
        if (it10.hasNext()) {
            next5 = it10.next();
            if (it10.hasNext()) {
                AppVersion version9 = ((RunestoneModule) next5).getVersion();
                do {
                    Object next10 = it10.next();
                    AppVersion version10 = ((RunestoneModule) next10).getVersion();
                    if (version9.compareTo(version10) < 0) {
                        next5 = next10;
                        version9 = version10;
                    }
                } while (it10.hasNext());
            }
        } else {
            next5 = null;
        }
        RunestoneModule runestoneModule5 = (RunestoneModule) next5;
        Class<?> clazz5 = runestoneModule5 != null ? runestoneModule5.getClazz() : null;
        Object objNewInstance5 = (clazz5 == null || (constructors = clazz5.getConstructors()) == null || (constructor = (Constructor) j.f1(constructors)) == null) ? null : constructor.newInstance(Arrays.copyOf(objArrCopyOf5, objArrCopyOf5.length));
        this.deletionModule = (GeneralPreferredContentDeletion) (objNewInstance5 != null ? objNewInstance5 instanceof GeneralPreferredContentDeletion : true ? objNewInstance5 : null);
        this.modules$delegate = k.G(new RunestoneGeneralPreferredContentApi$modules$2(this));
    }

    private final CoroutineContext getCoroutineContext() {
        return Dispatchers.getDefault().plus(this.pendingJobs);
    }

    public final ApiResult<n, GeneralPreferenceResultCode> analyzeGeneralPreferredContent() {
        Object next;
        String str;
        Pattern patternCompile;
        GeneralPreferredContentAnalysis generalPreferredContentAnalysis = this.analysisModule;
        GeneralPreferenceResultCode.Companion companion = GeneralPreferenceResultCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (generalPreferredContentAnalysis != null) {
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
                    dn.e eVar = !matcher.find(0) ? null : new dn.e(matcher, str2);
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(generalPreferredContentAnalysis.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<n, GeneralPreferenceResultCode> apiResultAnalyzeBlocking = generalPreferredContentAnalysis.analyzeBlocking();
                if (apiResultAnalyzeBlocking != null) {
                    return apiResultAnalyzeBlocking;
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

    public final ApiResult<Integer, GeneralPreferenceResultCode> countLogs() {
        Object next;
        String str;
        Pattern patternCompile;
        GeneralPreferredContentCount generalPreferredContentCount = this.countModule;
        GeneralPreferenceResultCode.Companion companion = GeneralPreferenceResultCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (generalPreferredContentCount != null) {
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
                    dn.e eVar = !matcher.find(0) ? null : new dn.e(matcher, str2);
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(generalPreferredContentCount.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<Integer, GeneralPreferenceResultCode> apiResultCount = generalPreferredContentCount.count();
                if (apiResultCount != null) {
                    return apiResultCount;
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

    public final ApiResult<n, GeneralPreferenceResultCode> deleteLogs() {
        Object next;
        String str;
        Pattern patternCompile;
        GeneralPreferredContentDeletion generalPreferredContentDeletion = this.deletionModule;
        GeneralPreferenceResultCode.Companion companion = GeneralPreferenceResultCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (generalPreferredContentDeletion != null) {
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
                    dn.e eVar = !matcher.find(0) ? null : new dn.e(matcher, str2);
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(generalPreferredContentDeletion.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<n, GeneralPreferenceResultCode> apiResultDelete = generalPreferredContentDeletion.delete();
                if (apiResultDelete != null) {
                    return apiResultDelete;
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

    public final ApiResult<List<GeneralPreferredContent>, GeneralPreferenceResultCode> getGeneralPreferredContentPreference() {
        Object next;
        String str;
        Pattern patternCompile;
        GeneralPreferredContentPreference generalPreferredContentPreference = this.preferenceModule;
        GeneralPreferenceResultCode.Companion companion = GeneralPreferenceResultCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (generalPreferredContentPreference != null) {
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
                    dn.e eVar = !matcher.find(0) ? null : new dn.e(matcher, str2);
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(generalPreferredContentPreference.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<List<GeneralPreferredContent>, GeneralPreferenceResultCode> apiResultPreference = generalPreferredContentPreference.preference();
                if (apiResultPreference != null) {
                    return apiResultPreference;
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

    @Override // com.samsung.android.rubin.sdk.common.SupportedRunestoneApi
    public List<Object> getModules() {
        return (List) this.modules$delegate.getValue();
    }

    public final ApiResult<n, GeneralPreferenceResultCode> insertGeneralPreferredContentLog(GeneralPreferredContentLog generalPreferredContentLog) {
        Object next;
        String str;
        Pattern patternCompile;
        k.m(generalPreferredContentLog, OdmProviderContract.WorkHistory.COLUMN_LOG);
        GeneralPreferredContentInsertion generalPreferredContentInsertion = this.insertionModule;
        GeneralPreferenceResultCode.Companion companion = GeneralPreferenceResultCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (generalPreferredContentInsertion != null) {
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
                    dn.e eVar = !matcher.find(0) ? null : new dn.e(matcher, str2);
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(generalPreferredContentInsertion.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<n, GeneralPreferenceResultCode> apiResultAddLog = generalPreferredContentInsertion.addLog(generalPreferredContentLog);
                if (apiResultAddLog != null) {
                    return apiResultAddLog;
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

    public final ApiResult<n, GeneralPreferenceResultCode> insertGeneralPreferredContentLogs(List<GeneralPreferredContentLog> list) {
        Object next;
        String str;
        Pattern patternCompile;
        k.m(list, "logs");
        GeneralPreferredContentInsertion generalPreferredContentInsertion = this.insertionModule;
        GeneralPreferenceResultCode.Companion companion = GeneralPreferenceResultCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (generalPreferredContentInsertion != null) {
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
                    dn.e eVar = !matcher.find(0) ? null : new dn.e(matcher, str2);
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(generalPreferredContentInsertion.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<n, GeneralPreferenceResultCode> apiResultSubmitLogBulk = generalPreferredContentInsertion.submitLogBulk(list);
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

    public final ApiResult<n, GeneralPreferenceResultCode> submitPreferredContentLog() {
        Object next;
        String str;
        Pattern patternCompile;
        GeneralPreferredContentInsertion generalPreferredContentInsertion = this.insertionModule;
        GeneralPreferenceResultCode.Companion companion = GeneralPreferenceResultCode.Companion;
        try {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1 = HighOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1.INSTANCE;
            if (generalPreferredContentInsertion != null) {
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
                    dn.e eVar = !matcher.find(0) ? null : new dn.e(matcher, str2);
                    InjectorKt.i(highOrderFunctionsKt$withCheckRunestonePrecondition$$inlined$get$1, "[1.3.35]Called module : " + a0.a(generalPreferredContentInsertion.getClass()).b() + " -> " + (eVar != null ? (String) ((dn.d) eVar.a()).get(1) : null));
                }
                ApiResult<n, GeneralPreferenceResultCode> apiResultSubmitLog = generalPreferredContentInsertion.submitLog();
                if (apiResultSubmitLog != null) {
                    return apiResultSubmitLog;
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

    public final void analyzeGeneralPreferredContent(ApiResultListener<n, GeneralPreferenceResultCode> apiResultListener) {
        k.m(apiResultListener, "listener");
        BuildersKt__Builders_commonKt.launch$default(this.coroutineScope, null, null, new AnonymousClass2(apiResultListener, null), 3, null);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public RunestoneGeneralPreferredContentApi(String str) {
        this(str, (Context) RunestoneGeneralPreferredContentApi$special$$inlined$get$1.INSTANCE.mo181invoke());
        k.m(str, OdmProviderContract.PATH_ODM_MODEL);
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
    }
}

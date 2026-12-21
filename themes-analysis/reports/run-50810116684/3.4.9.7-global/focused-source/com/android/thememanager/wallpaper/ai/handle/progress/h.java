package com.android.thememanager.wallpaper.ai.handle.progress;

import com.android.thememanager.basemodule.ai.db.AIWallpaperBean;
import com.android.thememanager.basemodule.ai.model.AIAcquireModel;
import com.android.thememanager.basemodule.utils.o;
import com.android.thememanager.util.ai.AiWallpaperDebugSim;
import com.android.thememanager.wallpaper.ai.core.k;
import com.miui.miapm.block.core.MethodRecorder;
import com.xiaomi.milab.videosdk.FrameRetriever;
import java.util.List;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Dispatchers;
import mg.l;
import mg.m;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes9.dex */
@com.android.thememanager.basemodule.ai.state.b(state = com.android.thememanager.basemodule.ai.state.a.f58111d, subState = com.android.thememanager.basemodule.ai.state.c.f58142g)
public final class h extends k {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    @l
    private final String f85515l;

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    @DebugMetadata(c = "com.android.thememanager.wallpaper.ai.handle.progress.PollWaitRequestHandle", f = "PollWaitRequestHandle.kt", i = {}, l = {50}, m = "onProcess", n = {}, s = {})
    static final class a extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        a(Continuation<? super a> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        @m
        public final Object invokeSuspend(@l Object obj) {
            MethodRecorder.i(18920);
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            Object objN = h.this.n(null, this);
            MethodRecorder.o(18920);
            return objN;
        }
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    @DebugMetadata(c = "com.android.thememanager.wallpaper.ai.handle.progress.PollWaitRequestHandle$onProcess$handle$1", f = "PollWaitRequestHandle.kt", i = {}, l = {FrameRetriever.XmsColorInfo.AV_PIX_FMT_GRAY12BE}, m = "invokeSuspend", n = {}, s = {})
    static final class b extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super k>, Object> {
        final /* synthetic */ AIWallpaperBean $bean;
        final /* synthetic */ long $deadline;
        final /* synthetic */ Ref.ObjectRef<String> $downloadUrl;
        final /* synthetic */ Ref.BooleanRef $isSkipLoading;
        final /* synthetic */ Ref.BooleanRef $isSuccess;
        int label;
        final /* synthetic */ h this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        b(Ref.BooleanRef booleanRef, long j10, h hVar, AIWallpaperBean aIWallpaperBean, Ref.BooleanRef booleanRef2, Ref.ObjectRef<String> objectRef, Continuation<? super b> continuation) {
            super(2, continuation);
            this.$isSuccess = booleanRef;
            this.$deadline = j10;
            this.this$0 = hVar;
            this.$bean = aIWallpaperBean;
            this.$isSkipLoading = booleanRef2;
            this.$downloadUrl = objectRef;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            MethodRecorder.i(18868);
            b bVar = new b(this.$isSuccess, this.$deadline, this.this$0, this.$bean, this.$isSkipLoading, this.$downloadUrl, continuation);
            MethodRecorder.o(18868);
            return bVar;
        }

        /* JADX WARN: Type inference failed for: r6v12, types: [T, java.lang.String] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object gVar;
            AIAcquireModel.AiAcquireBean aiAcquireBean;
            AIAcquireModel.AiAcquireBean aiAcquireBean2;
            AIAcquireModel.AiAcquireBean aiAcquireBean3;
            AIAcquireModel.AiAcquireBean aiAcquireBean4;
            String str;
            AIAcquireModel.AiAcquireBean aiAcquireBean5;
            AIAcquireModel.AiAcquireBean aiAcquireBean6;
            AIAcquireModel.AiAcquireBean aiAcquireBean7;
            AIAcquireModel.AiAcquireBean aiAcquireBean8;
            AIAcquireModel.AiAcquireBean aiAcquireBean9;
            AIAcquireModel.AiAcquireBean aiAcquireBean10;
            AIAcquireModel.AiAcquireBean aiAcquireBean11;
            AIAcquireModel.AiAcquireBean aiAcquireBean12;
            MethodRecorder.i(18867);
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i10 = this.label;
            if (i10 != 0 && i10 != 1) {
                IllegalStateException illegalStateException = new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                MethodRecorder.o(18867);
                throw illegalStateException;
            }
            ResultKt.throwOnFailure(obj);
            while (!this.$isSuccess.element) {
                if (System.currentTimeMillis() > this.$deadline) {
                    z8.a.n(this.this$0.l(), "poll wait timeout", new Object[0]);
                    d dVarN = e5.b.f161782a.n(1029, "poll wait timeout");
                    MethodRecorder.o(18867);
                    return dVarN;
                }
                d dVar = new d(1030, g.f85512n, null, false, 12, null);
                AIAcquireModel aIAcquireModelA = this.this$0.A(this.$bean);
                if (aIAcquireModelA == null) {
                    MethodRecorder.o(18867);
                    return dVar;
                }
                this.$bean.taskStatus = 2;
                if (Intrinsics.areEqual(aIAcquireModelA.errorCode, "4001-01-0034")) {
                    z8.a.n(this.this$0.l(), "poll wait response forbid", new Object[0]);
                    d dVarG = e5.b.f161782a.g(1012, "forbid");
                    MethodRecorder.o(18867);
                    return dVarG;
                }
                if (Intrinsics.areEqual(aIAcquireModelA.errorCode, "4001-02-0012")) {
                    z8.a.n(this.this$0.l(), "poll wait response wait", new Object[0]);
                    d dVarZ = e5.b.f161782a.z(1014, "wait line");
                    MethodRecorder.o(18867);
                    return dVarZ;
                }
                if (Intrinsics.areEqual(aIAcquireModelA.errorCode, "4001-01-0006")) {
                    z8.a.n(this.this$0.l(), "poll wait response risk", new Object[0]);
                    d dVarR = e5.b.f161782a.r(1016, "risky");
                    MethodRecorder.o(18867);
                    return dVarR;
                }
                if (Intrinsics.areEqual(aIAcquireModelA.errorCode, k.f85453j)) {
                    z8.a.n(this.this$0.l(), "poll wait response review fail", new Object[0]);
                    d dVarR2 = e5.b.f161782a.r(10004, "review fail");
                    MethodRecorder.o(18867);
                    return dVarR2;
                }
                if (Intrinsics.areEqual(aIAcquireModelA.errorCode, o.f60741f) || Intrinsics.areEqual(aIAcquireModelA.errorCode, o.f60743h)) {
                    z8.a.n(this.this$0.l(), "poll wait response usage limit: " + aIAcquireModelA.errorCode, new Object[0]);
                    d dVarN2 = e5.b.f161782a.n(1031, "usage limit");
                    MethodRecorder.o(18867);
                    return dVarN2;
                }
                List<AIAcquireModel.AiAcquireBean> list = aIAcquireModelA.data;
                if (list == null) {
                    d dVarN3 = e5.b.f161782a.n(4600, "acquire is error response null");
                    MethodRecorder.o(18867);
                    return dVarN3;
                }
                com.android.thememanager.wallpaper.ai.core.a.C0581a c0581a = com.android.thememanager.wallpaper.ai.core.a.f85420g;
                Integer numBoxInt = null;
                str = null;
                String str2 = null;
                numBoxInt = null;
                Integer numBoxInt2 = null;
                numBoxInt = null;
                Integer numBoxInt3 = null;
                numBoxInt = null;
                com.android.thememanager.wallpaper.ai.core.a.C0581a.b(c0581a, "run[" + this.$bean.bizId + "]: status = " + ((list == null || (aiAcquireBean12 = list.get(0)) == null) ? null : Boxing.boxInt(aiAcquireBean12.getTaskStatus())), null, 2, null);
                List<AIAcquireModel.AiAcquireBean> list2 = aIAcquireModelA.data;
                com.android.thememanager.wallpaper.ai.core.a.C0581a.b(c0581a, "contentStatus = " + ((list2 == null || (aiAcquireBean11 = list2.get(0)) == null) ? null : Boxing.boxInt(aiAcquireBean11.getContentStatus())), null, 2, null);
                List<AIAcquireModel.AiAcquireBean> list3 = aIAcquireModelA.data;
                Integer numBoxInt4 = (list3 == null || (aiAcquireBean10 = list3.get(0)) == null) ? null : Boxing.boxInt(aiAcquireBean10.getTaskStatus());
                if (numBoxInt4 != null && numBoxInt4.intValue() == 0) {
                    h hVar = this.this$0;
                    AIWallpaperBean aIWallpaperBean = this.$bean;
                    aIWallpaperBean.updateTime = System.currentTimeMillis();
                    aIWallpaperBean.taskStatus = 1;
                    hVar.u(aIWallpaperBean);
                } else if (numBoxInt4 != null && numBoxInt4.intValue() == 1) {
                    this.$isSuccess.element = true;
                } else {
                    if (numBoxInt4 == null || numBoxInt4.intValue() != 2) {
                        if (numBoxInt4 == null || numBoxInt4.intValue() != -1) {
                            List<AIAcquireModel.AiAcquireBean> list4 = aIAcquireModelA.data;
                            if (list4 != null && (aiAcquireBean = (AIAcquireModel.AiAcquireBean) CollectionsKt.firstOrNull((List) list4)) != null) {
                                numBoxInt = Boxing.boxInt(aiAcquireBean.getTaskStatus());
                            }
                            d dVarN4 = e5.b.f161782a.n(4600, "unknown taskStatus: " + numBoxInt);
                            MethodRecorder.o(18867);
                            return dVarN4;
                        }
                        List<AIAcquireModel.AiAcquireBean> list5 = aIAcquireModelA.data;
                        if (list5 != null && (aiAcquireBean2 = list5.get(0)) != null) {
                            numBoxInt3 = Boxing.boxInt(aiAcquireBean2.getContentStatus());
                        }
                        if (numBoxInt3 != null && numBoxInt3.intValue() == 3) {
                            d dVarN5 = e5.b.f161782a.n(1011, "ERROR_ILLEGAL_FAIL is error");
                            MethodRecorder.o(18867);
                            return dVarN5;
                        }
                        d dVarN6 = e5.b.f161782a.n(4600, g.f85512n);
                        MethodRecorder.o(18867);
                        return dVarN6;
                    }
                    List<AIAcquireModel.AiAcquireBean> list6 = aIAcquireModelA.data;
                    Integer numBoxInt5 = (list6 == null || (aiAcquireBean9 = list6.get(0)) == null) ? null : Boxing.boxInt(aiAcquireBean9.getContentStatus());
                    if (numBoxInt5 != null && numBoxInt5.intValue() == 2) {
                        this.$isSuccess.element = true;
                        this.$isSkipLoading.element = true;
                        Ref.ObjectRef<String> objectRef = this.$downloadUrl;
                        List<AIAcquireModel.AiAcquireBean> list7 = aIAcquireModelA.data;
                        objectRef.element = String.valueOf((list7 == null || (aiAcquireBean8 = list7.get(0)) == null) ? null : aiAcquireBean8.getGeneratedData());
                        h hVar2 = this.this$0;
                        AIWallpaperBean aIWallpaperBean2 = this.$bean;
                        aIWallpaperBean2.taskStatus = 2;
                        List<AIAcquireModel.AiAcquireBean> list8 = aIAcquireModelA.data;
                        aIWallpaperBean2.generatedContentType = (list8 == null || (aiAcquireBean7 = list8.get(0)) == null) ? 0 : aiAcquireBean7.getGeneratedContentType();
                        List<AIAcquireModel.AiAcquireBean> list9 = aIAcquireModelA.data;
                        aIWallpaperBean2.mtzUrl = (list9 == null || (aiAcquireBean6 = list9.get(0)) == null) ? null : aiAcquireBean6.mtzUrl;
                        List<AIAcquireModel.AiAcquireBean> list10 = aIAcquireModelA.data;
                        if (list10 != null && (aiAcquireBean5 = list10.get(0)) != null) {
                            str2 = aiAcquireBean5.styleCode;
                        }
                        aIWallpaperBean2.styleId = str2;
                        List<AIAcquireModel.AiAcquireBean> list11 = aIAcquireModelA.data;
                        if (list11 != null && (aiAcquireBean4 = list11.get(0)) != null && (str = aiAcquireBean4.picStyleUrl) != null) {
                            aIWallpaperBean2.stylePicDownloadPath = com.android.thememanager.util.b.a(aIWallpaperBean2.aesKey, str);
                        }
                        hVar2.u(aIWallpaperBean2);
                    } else {
                        if (numBoxInt5 == null || numBoxInt5.intValue() != 1) {
                            if (numBoxInt5 != null && numBoxInt5.intValue() == 3) {
                                d dVarN7 = e5.b.f161782a.n(1011, "ERROR_ILLEGAL_FAIL is error");
                                MethodRecorder.o(18867);
                                return dVarN7;
                            }
                            if (numBoxInt5 != null && numBoxInt5.intValue() == -1) {
                                d dVarN8 = e5.b.f161782a.n(4600, g.f85512n);
                                MethodRecorder.o(18867);
                                return dVarN8;
                            }
                            List<AIAcquireModel.AiAcquireBean> list12 = aIAcquireModelA.data;
                            if (list12 != null && (aiAcquireBean3 = (AIAcquireModel.AiAcquireBean) CollectionsKt.firstOrNull((List) list12)) != null) {
                                numBoxInt2 = Boxing.boxInt(aiAcquireBean3.getContentStatus());
                            }
                            d dVarN9 = e5.b.f161782a.n(4600, "unknown contentStatus: " + numBoxInt2 + " when taskStatus=2");
                            MethodRecorder.o(18867);
                            return dVarN9;
                        }
                        this.$isSuccess.element = true;
                    }
                }
                this.label = 1;
                if (DelayKt.delay(5000L, this) == coroutine_suspended) {
                    MethodRecorder.o(18867);
                    return coroutine_suspended;
                }
            }
            if (this.$isSkipLoading.element) {
                gVar = new c(com.android.thememanager.util.b.a(this.$bean.aesKey, this.$downloadUrl.element));
            } else {
                String bizId = this.$bean.bizId;
                Intrinsics.checkNotNullExpressionValue(bizId, "bizId");
                gVar = new g(bizId);
            }
            MethodRecorder.o(18867);
            return gVar;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super k> continuation) {
            MethodRecorder.i(18869);
            Object objInvokeSuspend = ((b) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            MethodRecorder.o(18869);
            return objInvokeSuspend;
        }
    }

    public h(@l String pollBizId) {
        Intrinsics.checkNotNullParameter(pollBizId, "pollBizId");
        this.f85515l = pollBizId;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final AIAcquireModel A(AIWallpaperBean aIWallpaperBean) {
        MethodRecorder.i(18935);
        if (AiWallpaperDebugSim.INSTANCE.shouldFailPoll(aIWallpaperBean)) {
            MethodRecorder.o(18935);
            return null;
        }
        AIAcquireModel aIAcquireModel = (AIAcquireModel) new com.android.thememanager.basemodule.ai.a().g(com.android.thememanager.basemodule.controller.online.f.m(aIWallpaperBean.bizId, aIWallpaperBean.isBuildRearScreen()), AIAcquireModel.class);
        MethodRecorder.o(18935);
        return aIAcquireModel;
    }

    @l
    public final String B() {
        MethodRecorder.i(18933);
        String str = this.f85515l;
        MethodRecorder.o(18933);
        return str;
    }

    /* JADX WARN: Code duplicated, block: B:8:0x001b  */
    @Override // com.android.thememanager.wallpaper.ai.core.k
    @m
    protected Object n(@l AIWallpaperBean aIWallpaperBean, @l Continuation<? super k> continuation) {
        a aVar;
        MethodRecorder.i(18934);
        if (continuation instanceof a) {
            aVar = (a) continuation;
            int i10 = aVar.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                aVar.label = i10 - Integer.MIN_VALUE;
            } else {
                aVar = new a(continuation);
            }
        } else {
            aVar = new a(continuation);
        }
        a aVar2 = aVar;
        Object objWithContext = aVar2.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = aVar2.label;
        if (i11 == 0) {
            ResultKt.throwOnFailure(objWithContext);
            aIWallpaperBean.bizId = this.f85515l;
            u(aIWallpaperBean);
            Ref.BooleanRef booleanRef = new Ref.BooleanRef();
            Ref.BooleanRef booleanRef2 = new Ref.BooleanRef();
            Ref.ObjectRef objectRef = new Ref.ObjectRef();
            objectRef.element = "";
            long jCurrentTimeMillis = System.currentTimeMillis() + 1800000;
            CoroutineDispatcher io2 = Dispatchers.getIO();
            b bVar = new b(booleanRef, jCurrentTimeMillis, this, aIWallpaperBean, booleanRef2, objectRef, null);
            aVar2.label = 1;
            objWithContext = BuildersKt.withContext(io2, bVar, aVar2);
            if (objWithContext == coroutine_suspended) {
                MethodRecorder.o(18934);
                return coroutine_suspended;
            }
        } else {
            if (i11 != 1) {
                IllegalStateException illegalStateException = new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                MethodRecorder.o(18934);
                throw illegalStateException;
            }
            ResultKt.throwOnFailure(objWithContext);
        }
        k kVar = (k) objWithContext;
        MethodRecorder.o(18934);
        return kVar;
    }
}

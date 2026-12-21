package com.android.thememanager.wallpaper.ai.handle.progress;

import android.util.Log;
import com.android.thememanager.basemodule.ai.db.AIWallpaperBean;
import com.android.thememanager.basemodule.ai.model.AIAcquireModel;
import com.android.thememanager.basemodule.utils.o;
import com.android.thememanager.wallpaper.ai.core.k;
import com.miui.miapm.block.core.MethodRecorder;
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
import kotlin.jvm.internal.DefaultConstructorMarker;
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
@com.android.thememanager.basemodule.ai.state.b(maxProgress = 70, minProgress = 40, state = com.android.thememanager.basemodule.ai.state.a.f58111d, subState = com.android.thememanager.basemodule.ai.state.c.f58141f)
public final class g extends k {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    @l
    public static final a f85511m = new a(null);

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    @l
    public static final String f85512n = "acquire is error";

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final long f85513o = 1800000;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    @l
    private final String f85514l;

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    public static final class a {
        public /* synthetic */ a(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private a() {
        }
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    @DebugMetadata(c = "com.android.thememanager.wallpaper.ai.handle.progress.PollRequestHandle", f = "PollRequestHandle.kt", i = {}, l = {51}, m = "onProcess", n = {}, s = {})
    static final class b extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        b(Continuation<? super b> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        @m
        public final Object invokeSuspend(@l Object obj) {
            MethodRecorder.i(18859);
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            Object objN = g.this.n(null, this);
            MethodRecorder.o(18859);
            return objN;
        }
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    @DebugMetadata(c = "com.android.thememanager.wallpaper.ai.handle.progress.PollRequestHandle$onProcess$handle$1", f = "PollRequestHandle.kt", i = {}, l = {58}, m = "invokeSuspend", n = {}, s = {})
    static final class c extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super k>, Object> {
        final /* synthetic */ AIWallpaperBean $bean;
        final /* synthetic */ long $deadline;
        final /* synthetic */ Ref.ObjectRef<String> $downloadUrl;
        final /* synthetic */ Ref.BooleanRef $isSuccess;
        int label;
        final /* synthetic */ g this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        c(Ref.BooleanRef booleanRef, long j10, g gVar, AIWallpaperBean aIWallpaperBean, Ref.ObjectRef<String> objectRef, Continuation<? super c> continuation) {
            super(2, continuation);
            this.$isSuccess = booleanRef;
            this.$deadline = j10;
            this.this$0 = gVar;
            this.$bean = aIWallpaperBean;
            this.$downloadUrl = objectRef;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            MethodRecorder.i(18846);
            c cVar = new c(this.$isSuccess, this.$deadline, this.this$0, this.$bean, this.$downloadUrl, continuation);
            MethodRecorder.o(18846);
            return cVar;
        }

        /* JADX WARN: Code duplicated, block: B:11:0x0029  */
        /* JADX WARN: Code duplicated, block: B:13:0x0033  */
        /* JADX WARN: Code duplicated, block: B:15:0x004c  */
        /* JADX WARN: Code duplicated, block: B:171:0x034a  */
        /* JADX WARN: Code duplicated, block: B:17:0x0056  */
        /* JADX WARN: Code duplicated, block: B:21:0x0064  */
        /* JADX WARN: Code duplicated, block: B:23:0x0076  */
        /* JADX WARN: Code duplicated, block: B:25:0x0085  */
        /* JADX WARN: Code duplicated, block: B:27:0x00a0  */
        /* JADX WARN: Code duplicated, block: B:29:0x00aa  */
        /* JADX WARN: Code duplicated, block: B:31:0x00c5  */
        /* JADX WARN: Code duplicated, block: B:33:0x00cf  */
        /* JADX WARN: Code duplicated, block: B:35:0x00ea  */
        /* JADX WARN: Code duplicated, block: B:37:0x00f4  */
        /* JADX WARN: Code duplicated, block: B:39:0x010f  */
        /* JADX WARN: Type inference failed for: r6v11, types: [T, java.lang.String] */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:16:0x0054 -> B:19:0x005a). Please report as a decompilation issue!!! */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            AIAcquireModel.AiAcquireBean aiAcquireBean;
            AIAcquireModel.AiAcquireBean aiAcquireBean2;
            AIAcquireModel.AiAcquireBean aiAcquireBean3;
            AIAcquireModel.AiAcquireBean aiAcquireBean4;
            AIAcquireModel.AiAcquireBean aiAcquireBean5;
            String str;
            AIAcquireModel.AiAcquireBean aiAcquireBean6;
            AIAcquireModel.AiAcquireBean aiAcquireBean7;
            AIAcquireModel.AiAcquireBean aiAcquireBean8;
            AIAcquireModel.AiAcquireBean aiAcquireBean9;
            AIAcquireModel.AiAcquireBean aiAcquireBean10;
            AIAcquireModel.AiAcquireBean aiAcquireBean11;
            MethodRecorder.i(18845);
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i10 = this.label;
            if (i10 == 0) {
                ResultKt.throwOnFailure(obj);
                if (this.$isSuccess.element) {
                    com.android.thememanager.wallpaper.ai.handle.progress.c cVar = new com.android.thememanager.wallpaper.ai.handle.progress.c(com.android.thememanager.util.b.a(this.$bean.aesKey, this.$downloadUrl.element));
                    MethodRecorder.o(18845);
                    return cVar;
                }
                if (System.currentTimeMillis() > this.$deadline) {
                    z8.a.n(this.this$0.l(), "poll timeout", new Object[0]);
                    d dVarN = e5.b.f161782a.n(1029, "poll timeout");
                    MethodRecorder.o(18845);
                    return dVarN;
                }
                this.label = 1;
                if (DelayKt.delay(5000L, this) == coroutine_suspended) {
                    MethodRecorder.o(18845);
                    return coroutine_suspended;
                }
            } else {
                if (i10 != 1) {
                    IllegalStateException illegalStateException = new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    MethodRecorder.o(18845);
                    throw illegalStateException;
                }
                ResultKt.throwOnFailure(obj);
            }
            AIAcquireModel aIAcquireModelA = this.this$0.A(this.$bean);
            if (aIAcquireModelA == null) {
                d dVar = new d(1030, g.f85512n, null, false, 12, null);
                MethodRecorder.o(18845);
                return dVar;
            }
            this.$bean.taskStatus = 2;
            if (!Intrinsics.areEqual(aIAcquireModelA.errorCode, "4001-01-0034")) {
                z8.a.n(this.this$0.l(), "poll response forbid", new Object[0]);
                d dVarG = e5.b.f161782a.g(1012, "forbid");
                MethodRecorder.o(18845);
                return dVarG;
            }
            if (!Intrinsics.areEqual(aIAcquireModelA.errorCode, "4001-02-0012")) {
                z8.a.n(this.this$0.l(), "poll response wait", new Object[0]);
                d dVarZ = e5.b.f161782a.z(1014, "wait line");
                MethodRecorder.o(18845);
                return dVarZ;
            }
            if (!Intrinsics.areEqual(aIAcquireModelA.errorCode, "4001-01-0006")) {
                z8.a.n(this.this$0.l(), "poll response risk", new Object[0]);
                d dVarR = e5.b.f161782a.r(1016, "risky");
                MethodRecorder.o(18845);
                return dVarR;
            }
            if (!Intrinsics.areEqual(aIAcquireModelA.errorCode, k.f85453j)) {
                z8.a.n(this.this$0.l(), "poll response review fail", new Object[0]);
                d dVarR2 = e5.b.f161782a.r(10004, "review fail");
                MethodRecorder.o(18845);
                return dVarR2;
            }
            if (!Intrinsics.areEqual(aIAcquireModelA.errorCode, o.f60741f) || Intrinsics.areEqual(aIAcquireModelA.errorCode, o.f60743h)) {
                z8.a.n(this.this$0.l(), "poll response usage limit: " + aIAcquireModelA.errorCode, new Object[0]);
                d dVarN2 = e5.b.f161782a.n(1031, "usage limit");
                MethodRecorder.o(18845);
                return dVarN2;
            }
            List<AIAcquireModel.AiAcquireBean> list = aIAcquireModelA.data;
            if (list == null) {
                d dVarN3 = e5.b.f161782a.n(4600, g.f85512n);
                MethodRecorder.o(18845);
                return dVarN3;
            }
            Integer numBoxInt = null;
            str = null;
            String str2 = null;
            numBoxInt = null;
            Integer numBoxInt2 = null;
            numBoxInt = null;
            Integer numBoxInt3 = null;
            numBoxInt = null;
            Integer numBoxInt4 = null;
            numBoxInt = null;
            Integer numBoxInt5 = (list == null || (aiAcquireBean11 = list.get(0)) == null) ? null : Boxing.boxInt(aiAcquireBean11.getTaskStatus());
            if (numBoxInt5 != null && numBoxInt5.intValue() == 2) {
                List<AIAcquireModel.AiAcquireBean> list2 = aIAcquireModelA.data;
                Integer numBoxInt6 = (list2 == null || (aiAcquireBean10 = list2.get(0)) == null) ? null : Boxing.boxInt(aiAcquireBean10.getContentStatus());
                if (numBoxInt6 != null && numBoxInt6.intValue() == 2) {
                    this.$isSuccess.element = true;
                    Ref.ObjectRef<String> objectRef = this.$downloadUrl;
                    List<AIAcquireModel.AiAcquireBean> list3 = aIAcquireModelA.data;
                    objectRef.element = String.valueOf((list3 == null || (aiAcquireBean9 = list3.get(0)) == null) ? null : aiAcquireBean9.getGeneratedData());
                    g gVar = this.this$0;
                    AIWallpaperBean aIWallpaperBean = this.$bean;
                    aIWallpaperBean.taskStatus = 2;
                    List<AIAcquireModel.AiAcquireBean> list4 = aIAcquireModelA.data;
                    aIWallpaperBean.generatedContentType = (list4 == null || (aiAcquireBean8 = list4.get(0)) == null) ? 0 : aiAcquireBean8.getGeneratedContentType();
                    List<AIAcquireModel.AiAcquireBean> list5 = aIAcquireModelA.data;
                    aIWallpaperBean.mtzUrl = (list5 == null || (aiAcquireBean7 = list5.get(0)) == null) ? null : aiAcquireBean7.mtzUrl;
                    List<AIAcquireModel.AiAcquireBean> list6 = aIAcquireModelA.data;
                    if (list6 != null && (aiAcquireBean6 = list6.get(0)) != null) {
                        str2 = aiAcquireBean6.styleCode;
                    }
                    aIWallpaperBean.styleId = str2;
                    List<AIAcquireModel.AiAcquireBean> list7 = aIAcquireModelA.data;
                    if (list7 != null && (aiAcquireBean5 = list7.get(0)) != null && (str = aiAcquireBean5.picStyleUrl) != null) {
                        aIWallpaperBean.stylePicDownloadPath = com.android.thememanager.util.b.a(aIWallpaperBean.aesKey, str);
                    }
                    gVar.u(aIWallpaperBean);
                } else {
                    if (numBoxInt6 != null && numBoxInt6.intValue() == 3) {
                        d dVarN4 = e5.b.f161782a.n(1011, "ERROR_ILLEGAL_FAIL is error");
                        MethodRecorder.o(18845);
                        return dVarN4;
                    }
                    if (numBoxInt6 != null && numBoxInt6.intValue() == -1) {
                        d dVarN5 = e5.b.f161782a.n(4600, g.f85512n);
                        MethodRecorder.o(18845);
                        return dVarN5;
                    }
                    if (numBoxInt6 == null || numBoxInt6.intValue() != 1) {
                        List<AIAcquireModel.AiAcquireBean> list8 = aIAcquireModelA.data;
                        if (list8 != null && (aiAcquireBean4 = list8.get(0)) != null) {
                            numBoxInt2 = Boxing.boxInt(aiAcquireBean4.getContentStatus());
                        }
                        d dVarN6 = e5.b.f161782a.n(4600, "unknown contentStatus: " + numBoxInt2 + " when taskStatus=2");
                        MethodRecorder.o(18845);
                        return dVarN6;
                    }
                }
            } else {
                if (numBoxInt5 != null && numBoxInt5.intValue() == -1) {
                    List<AIAcquireModel.AiAcquireBean> list9 = aIAcquireModelA.data;
                    if (list9 != null && (aiAcquireBean3 = list9.get(0)) != null) {
                        numBoxInt3 = Boxing.boxInt(aiAcquireBean3.getContentStatus());
                    }
                    if (numBoxInt3 != null && numBoxInt3.intValue() == 3) {
                        d dVarN7 = e5.b.f161782a.n(1011, "ERROR_ILLEGAL_FAIL is error");
                        MethodRecorder.o(18845);
                        return dVarN7;
                    }
                    d dVarN8 = e5.b.f161782a.n(4600, g.f85512n);
                    MethodRecorder.o(18845);
                    return dVarN8;
                }
                if (numBoxInt5 == null || numBoxInt5.intValue() != 1) {
                    List<AIAcquireModel.AiAcquireBean> list10 = aIAcquireModelA.data;
                    if (list10 != null && (aiAcquireBean = (AIAcquireModel.AiAcquireBean) CollectionsKt.firstOrNull((List) list10)) != null) {
                        numBoxInt = Boxing.boxInt(aiAcquireBean.getTaskStatus());
                    }
                    d dVarN9 = e5.b.f161782a.n(4600, "unknown taskStatus: " + numBoxInt);
                    MethodRecorder.o(18845);
                    return dVarN9;
                }
                List<AIAcquireModel.AiAcquireBean> list11 = aIAcquireModelA.data;
                if (list11 != null && (aiAcquireBean2 = list11.get(0)) != null) {
                    numBoxInt4 = Boxing.boxInt(aiAcquireBean2.getContentStatus());
                }
                if (numBoxInt4 != null && numBoxInt4.intValue() == -1) {
                    d dVarN10 = e5.b.f161782a.n(4600, g.f85512n);
                    MethodRecorder.o(18845);
                    return dVarN10;
                }
                if (numBoxInt4 != null && numBoxInt4.intValue() == 3) {
                    d dVarN11 = e5.b.f161782a.n(1011, "ERROR_ILLEGAL_FAIL is error");
                    MethodRecorder.o(18845);
                    return dVarN11;
                }
            }
            Log.e(this.this$0.l(), "response:" + aIAcquireModelA);
            if (this.$isSuccess.element) {
                com.android.thememanager.wallpaper.ai.handle.progress.c cVar2 = new com.android.thememanager.wallpaper.ai.handle.progress.c(com.android.thememanager.util.b.a(this.$bean.aesKey, this.$downloadUrl.element));
                MethodRecorder.o(18845);
                return cVar2;
            }
            if (System.currentTimeMillis() > this.$deadline) {
                z8.a.n(this.this$0.l(), "poll timeout", new Object[0]);
                d dVarN12 = e5.b.f161782a.n(1029, "poll timeout");
                MethodRecorder.o(18845);
                return dVarN12;
            }
            this.label = 1;
            if (DelayKt.delay(5000L, this) == coroutine_suspended) {
                MethodRecorder.o(18845);
                return coroutine_suspended;
            }
            AIAcquireModel aIAcquireModelA2 = this.this$0.A(this.$bean);
            if (aIAcquireModelA2 == null) {
                d dVar2 = new d(1030, g.f85512n, null, false, 12, null);
                MethodRecorder.o(18845);
                return dVar2;
            }
            this.$bean.taskStatus = 2;
            if (!Intrinsics.areEqual(aIAcquireModelA2.errorCode, "4001-01-0034")) {
                z8.a.n(this.this$0.l(), "poll response forbid", new Object[0]);
                d dVarG2 = e5.b.f161782a.g(1012, "forbid");
                MethodRecorder.o(18845);
                return dVarG2;
            }
            if (!Intrinsics.areEqual(aIAcquireModelA2.errorCode, "4001-02-0012")) {
                z8.a.n(this.this$0.l(), "poll response wait", new Object[0]);
                d dVarZ2 = e5.b.f161782a.z(1014, "wait line");
                MethodRecorder.o(18845);
                return dVarZ2;
            }
            if (!Intrinsics.areEqual(aIAcquireModelA2.errorCode, "4001-01-0006")) {
                z8.a.n(this.this$0.l(), "poll response risk", new Object[0]);
                d dVarR3 = e5.b.f161782a.r(1016, "risky");
                MethodRecorder.o(18845);
                return dVarR3;
            }
            if (!Intrinsics.areEqual(aIAcquireModelA2.errorCode, k.f85453j)) {
                z8.a.n(this.this$0.l(), "poll response review fail", new Object[0]);
                d dVarR4 = e5.b.f161782a.r(10004, "review fail");
                MethodRecorder.o(18845);
                return dVarR4;
            }
            if (Intrinsics.areEqual(aIAcquireModelA2.errorCode, o.f60741f)) {
            }
            z8.a.n(this.this$0.l(), "poll response usage limit: " + aIAcquireModelA2.errorCode, new Object[0]);
            d dVarN13 = e5.b.f161782a.n(1031, "usage limit");
            MethodRecorder.o(18845);
            return dVarN13;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super k> continuation) {
            MethodRecorder.i(18847);
            Object objInvokeSuspend = ((c) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            MethodRecorder.o(18847);
            return objInvokeSuspend;
        }
    }

    public g(@l String pollBizId) {
        Intrinsics.checkNotNullParameter(pollBizId, "pollBizId");
        this.f85514l = pollBizId;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final AIAcquireModel A(AIWallpaperBean aIWallpaperBean) {
        MethodRecorder.i(18891);
        AIAcquireModel aIAcquireModel = (AIAcquireModel) new com.android.thememanager.basemodule.ai.a().g(com.android.thememanager.basemodule.controller.online.f.m(aIWallpaperBean.bizId, aIWallpaperBean.isBuildRearScreen()), AIAcquireModel.class);
        MethodRecorder.o(18891);
        return aIAcquireModel;
    }

    @l
    public final String B() {
        MethodRecorder.i(18889);
        String str = this.f85514l;
        MethodRecorder.o(18889);
        return str;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.android.thememanager.wallpaper.ai.core.k
    @m
    protected Object n(@l AIWallpaperBean aIWallpaperBean, @l Continuation<? super k> continuation) {
        b bVar;
        MethodRecorder.i(18890);
        if (continuation instanceof b) {
            bVar = (b) continuation;
            int i10 = bVar.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                bVar.label = i10 - Integer.MIN_VALUE;
            } else {
                bVar = new b(continuation);
            }
        } else {
            bVar = new b(continuation);
        }
        Object objWithContext = bVar.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = bVar.label;
        if (i11 == 0) {
            ResultKt.throwOnFailure(objWithContext);
            aIWallpaperBean.bizId = this.f85514l;
            u(aIWallpaperBean);
            Ref.ObjectRef objectRef = new Ref.ObjectRef();
            objectRef.element = "";
            Ref.BooleanRef booleanRef = new Ref.BooleanRef();
            long jCurrentTimeMillis = System.currentTimeMillis() + 1800000;
            CoroutineDispatcher io2 = Dispatchers.getIO();
            c cVar = new c(booleanRef, jCurrentTimeMillis, this, aIWallpaperBean, objectRef, null);
            bVar.label = 1;
            objWithContext = BuildersKt.withContext(io2, cVar, bVar);
            if (objWithContext == coroutine_suspended) {
                MethodRecorder.o(18890);
                return coroutine_suspended;
            }
        } else {
            if (i11 != 1) {
                IllegalStateException illegalStateException = new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                MethodRecorder.o(18890);
                throw illegalStateException;
            }
            ResultKt.throwOnFailure(objWithContext);
        }
        k kVar = (k) objWithContext;
        MethodRecorder.o(18890);
        return kVar;
    }
}

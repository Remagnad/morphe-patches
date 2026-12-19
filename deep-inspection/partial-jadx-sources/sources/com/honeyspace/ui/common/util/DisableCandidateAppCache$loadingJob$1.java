package com.honeyspace.ui.common.util;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
@DebugMetadata(c = "com.honeyspace.ui.common.util.DisableCandidateAppCache$loadingJob$1", f = "DisableCandidateAppCache.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class DisableCandidateAppCache$loadingJob$1 extends SuspendLambda implements um.e {
    int label;
    final /* synthetic */ DisableCandidateAppCache this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DisableCandidateAppCache$loadingJob$1(DisableCandidateAppCache disableCandidateAppCache, Continuation<? super DisableCandidateAppCache$loadingJob$1> continuation) {
        super(2, continuation);
        this.this$0 = disableCandidateAppCache;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new DisableCandidateAppCache$loadingJob$1(this.this$0, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        LogTagBuildersKt.info(this.this$0, "init disable cache");
        this.this$0.loadEnterprisePolicyBlockUninstallList();
        this.this$0.loadEnterprisePolicyBlockUninstallAllowlist();
        this.this$0.loadDisableCandidateAppListFromMetaData();
        this.this$0.addNonDisableAppToListFromXML();
        this.this$0.addDisableAndUninstallBlockedAppToListFromCSC();
        this.this$0.getHomePackageList();
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((DisableCandidateAppCache$loadingJob$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}

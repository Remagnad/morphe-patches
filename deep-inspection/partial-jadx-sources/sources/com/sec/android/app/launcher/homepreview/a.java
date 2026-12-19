package com.sec.android.app.launcher.homepreview;

import android.content.Context;
import android.os.Bundle;
import com.honeyspace.common.log.LogTagBuildersKt;
import dagger.hilt.android.EntryPointAccessors;
import gi.k;
import gl.t;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import nl.m;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends SuspendLambda implements e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f8161e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Context f8162h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Bundle f8163i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ HomePreviewProvider f8164j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(Context context, Bundle bundle, HomePreviewProvider homePreviewProvider, Continuation continuation) {
        super(2, continuation);
        this.f8162h = context;
        this.f8163i = bundle;
        this.f8164j = homePreviewProvider;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new a(this.f8162h, this.f8163i, this.f8164j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((a) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f8161e;
        if (i6 == 0) {
            uh.a.l0(obj);
            Context applicationContext = this.f8162h.getApplicationContext();
            k.l(applicationContext, "it.applicationContext");
            m mVar = (m) ((t) ((HomePreviewProvider.a) EntryPointAccessors.fromApplication(applicationContext, HomePreviewProvider.a.class))).f12474f1.get();
            this.f8161e = 1;
            obj = mVar.e(this.f8163i, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        boolean zBooleanValue = ((Boolean) obj).booleanValue();
        Bundle bundle = new Bundle();
        LogTagBuildersKt.info(this.f8164j, "savePreviewFile " + zBooleanValue);
        bundle.putBoolean("result", zBooleanValue);
        return bundle;
    }
}

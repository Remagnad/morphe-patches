package com.honeyspace.core.repository;

import android.content.Intent;
import android.os.UserHandle;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.PackageOperation;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes.dex */
public final class l1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f6005e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f6006h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ q1 f6007i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l1(q1 q1Var, Continuation continuation) {
        super(2, continuation);
        this.f6007i = q1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        l1 l1Var = new l1(this.f6007i, continuation);
        l1Var.f6006h = obj;
        return l1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((l1) create((Intent) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f6005e;
        mm.n nVar = mm.n.f17980a;
        if (i6 == 0) {
            uh.a.l0(obj);
            Intent intent = (Intent) this.f6006h;
            String action = intent.getAction();
            String stringExtra = intent.getStringExtra("android.intent.extra.PACKAGE_NAME");
            UserHandle userHandle = (UserHandle) intent.getParcelableExtra("android.intent.extra.USER", UserHandle.class);
            if (action != null && stringExtra != null && userHandle != null) {
                StringBuilder sbM = i4.e.m("receive ", action, " ", stringExtra, " ");
                sbM.append(userHandle);
                String string = sbM.toString();
                q1 q1Var = this.f6007i;
                LogTagBuildersKt.info(q1Var, string);
                PackageOperation removed = gi.k.d(action, "com.samsung.android.intent.action.PACKAGE_UNINSTALL_STARTED") ? new PackageOperation.Removed(stringExtra, userHandle) : new PackageOperation.Added(stringExtra, userHandle, nm.o.f18313e);
                MutableSharedFlow mutableSharedFlow = q1Var.f6074m;
                this.f6005e = 1;
                if (mutableSharedFlow.emit(removed, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return nVar;
    }
}

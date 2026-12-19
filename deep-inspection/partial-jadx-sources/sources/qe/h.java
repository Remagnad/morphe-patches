package qe;

import android.view.ViewParent;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20883e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ k f20884h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ float f20885i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(k kVar, float f10, Continuation continuation) {
        super(2, continuation);
        this.f20884h = kVar;
        this.f20885i = f10;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new h(this.f20884h, this.f20885i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20883e;
        if (i6 == 0) {
            uh.a.l0(obj);
            k kVar = this.f20884h;
            ViewParent viewParent = kVar.f20890e;
            gi.k.k(viewParent, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.touchcontroller.RecentsViewOperation");
            float f10 = this.f20885i;
            ((b) viewParent).b(f10);
            Float fBoxFloat = Boxing.boxFloat(f10);
            this.f20883e = 1;
            if (kVar.f20907y.emit(fBoxFloat, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}

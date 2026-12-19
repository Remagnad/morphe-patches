package h8;

import com.honeyspace.sdk.source.IconSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class r2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f12854e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y2 f12855h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r2(y2 y2Var, Continuation continuation) {
        super(2, continuation);
        this.f12855h = y2Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new r2(this.f12855h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((r2) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f12854e;
        if (i6 == 0) {
            uh.a.l0(obj);
            y2 y2Var = this.f12855h;
            if (y2Var.f12899e.getIconSource().needToClearIconCache(false)) {
                IconSource iconSource = y2Var.f12899e.getIconSource();
                this.f12854e = 1;
                if (iconSource.clearIconCacheAndDB("clear condition in clearUIInfo", this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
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

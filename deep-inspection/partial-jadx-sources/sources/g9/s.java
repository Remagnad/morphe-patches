package g9;

import com.sec.android.app.launcher.R;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class s extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11965e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ t f11966h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ v f11967i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s(t tVar, v vVar, Continuation continuation) {
        super(2, continuation);
        this.f11966h = tVar;
        this.f11967i = vVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new s(this.f11966h, this.f11967i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((s) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f11965e;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f11965e = 1;
            obj = t.j(this.f11966h, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        c9.w0 w0Var = (c9.w0) obj;
        if (w0Var == null) {
            return null;
        }
        w0Var.f4275h = this.f11967i.c().getString(R.string.search_card_cp_recommend_title, "Spotify");
        return w0Var;
    }
}

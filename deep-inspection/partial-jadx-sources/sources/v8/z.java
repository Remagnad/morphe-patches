package v8;

import android.content.SharedPreferences;
import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes.dex */
public final class z extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f24375e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i0 f24376h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ String f24377i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z(i0 i0Var, String str, Continuation continuation) {
        super(2, continuation);
        this.f24376h = i0Var;
        this.f24377i = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new z(this.f24376h, this.f24377i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((z) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f24375e;
        mm.n nVar = mm.n.f17980a;
        i0 i0Var = this.f24376h;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
        }
        uh.a.l0(obj);
        StringBuilder sb2 = new StringBuilder("reload ");
        String str = this.f24377i;
        sb2.append(str);
        LogTagBuildersKt.info(i0Var, sb2.toString());
        boolean zR = i0Var.r();
        if (i0Var.u().contains("dark_mode_icon_enabled") && i0Var.u().getBoolean("dark_mode_icon_enabled", zR) == zR) {
            LogTagBuildersKt.info(i0Var, "skip reload");
            return nVar;
        }
        SharedPreferences.Editor editorEdit = i0Var.u().edit();
        editorEdit.putBoolean("dark_mode_icon_enabled", zR);
        editorEdit.apply();
        this.f24375e = 1;
        if (i0Var.p(str, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        MutableSharedFlow mutableSharedFlow = i0Var.f24311r;
        this.f24375e = 2;
        return mutableSharedFlow.emit(nVar, this) == coroutine_suspended ? coroutine_suspended : nVar;
    }
}

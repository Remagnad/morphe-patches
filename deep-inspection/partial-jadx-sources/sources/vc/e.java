package vc;

import androidx.fragment.app.y;
import com.honeyspace.ui.common.taskChangerLayout.DisplayStyle;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableStateFlow;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f24447e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i f24448h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ sc.j f24449i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(i iVar, sc.j jVar, Continuation continuation) {
        super(2, continuation);
        this.f24448h = iVar;
        this.f24449i = jVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e(this.f24448h, this.f24449i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f24447e;
        if (i6 == 0) {
            uh.a.l0(obj);
            i iVar = this.f24448h;
            MutableStateFlow<DisplayStyle> portDisplayStyle = iVar.f24459l.getPortDisplayStyle();
            k2.d dVar = new k2.d(5, iVar, this.f24449i);
            this.f24447e = 1;
            if (portDisplayStyle.collect(dVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        throw new y();
    }
}

package q4;

import com.android.homescreen.settings.AboutPageActivity;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Deferred;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: loaded from: classes.dex */
public final class c extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20508e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f20509h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ AboutPageActivity f20510i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(AboutPageActivity aboutPageActivity, Continuation continuation) {
        super(2, continuation);
        this.f20510i = aboutPageActivity;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        c cVar = new c(this.f20510i, continuation);
        cVar.f20509h = obj;
        return cVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        AboutPageActivity aboutPageActivity;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20508e;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope = (CoroutineScope) this.f20509h;
            AboutPageActivity aboutPageActivity2 = this.f20510i;
            y1.a aVar = aboutPageActivity2.f4760m;
            if (aVar == null) {
                gi.k.Z("binding");
                throw null;
            }
            ((jl.a) aVar.f25911b).f15717p.setVisibility(0);
            Deferred deferredAsync$default = BuildersKt__Builders_commonKt.async$default(coroutineScope, Dispatchers.getIO(), null, new b(aboutPageActivity2, null), 2, null);
            this.f20509h = aboutPageActivity2;
            this.f20508e = 1;
            Object objAwait = deferredAsync$default.await(this);
            if (objAwait == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = objAwait;
            aboutPageActivity = aboutPageActivity2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            aboutPageActivity = (AboutPageActivity) this.f20509h;
            uh.a.l0(obj);
        }
        int i10 = AboutPageActivity.f4757q;
        aboutPageActivity.n((Integer) obj);
        return mm.n.f17980a;
    }
}

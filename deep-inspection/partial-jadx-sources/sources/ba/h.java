package ba;

import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.RepeatOnLifecycleKt;
import com.honeyspace.search.ui.honeypot.presentation.privacy.SearchPrivacyPermissionActivity;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f3669e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SearchPrivacyPermissionActivity f3670h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(SearchPrivacyPermissionActivity searchPrivacyPermissionActivity, Continuation continuation) {
        super(2, continuation);
        this.f3670h = searchPrivacyPermissionActivity;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new h(this.f3670h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f3669e;
        if (i6 == 0) {
            uh.a.l0(obj);
            SearchPrivacyPermissionActivity searchPrivacyPermissionActivity = this.f3670h;
            Lifecycle lifecycle = searchPrivacyPermissionActivity.getLifecycle();
            gi.k.l(lifecycle, "lifecycle");
            Lifecycle.State state = Lifecycle.State.STARTED;
            g gVar = new g(searchPrivacyPermissionActivity, null);
            this.f3669e = 1;
            if (RepeatOnLifecycleKt.repeatOnLifecycle(lifecycle, state, gVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return n.f17980a;
    }
}

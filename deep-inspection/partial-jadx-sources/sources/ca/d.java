package ca;

import androidx.preference.SwitchPreferenceCompat;
import com.honeyspace.search.ui.setting.CategoryPreferenceFragment;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ CategoryPreferenceFragment f4297e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(CategoryPreferenceFragment categoryPreferenceFragment, Continuation continuation) {
        super(2, continuation);
        this.f4297e = categoryPreferenceFragment;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d(this.f4297e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        d dVar = (d) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        dVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = CategoryPreferenceFragment.G;
        CategoryPreferenceFragment categoryPreferenceFragment = this.f4297e;
        categoryPreferenceFragment.x((SwitchPreferenceCompat) categoryPreferenceFragment.t().Y("all_apps"));
        return mm.n.f17980a;
    }
}

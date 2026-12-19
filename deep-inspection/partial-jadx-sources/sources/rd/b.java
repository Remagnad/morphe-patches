package rd;

import android.content.ComponentName;
import com.honeyspace.ui.honeypots.suggestedapps.viewmodel.SuggestedAppsViewModel;
import gi.k;
import jd.h;
import jd.i;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f21639e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SuggestedAppsViewModel f21640h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(SuggestedAppsViewModel suggestedAppsViewModel, Continuation continuation) {
        super(2, continuation);
        this.f21640h = suggestedAppsViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b bVar = new b(this.f21640h, continuation);
        bVar.f21639e = obj;
        return bVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        b bVar = (b) create((ComponentName) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        bVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        ComponentName componentName = (ComponentName) this.f21639e;
        i iVar = (i) this.f21640h.f7155h;
        iVar.getClass();
        k.m(componentName, "cn");
        BuildersKt__Builders_commonKt.launch$default(iVar.f15493k, iVar.f15494l, null, new h(iVar, componentName, null), 2, null);
        return n.f17980a;
    }
}

package l8;

import android.content.Context;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySystemController;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ g f16749e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Context f16750h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(g gVar, Context context, Continuation continuation) {
        super(2, continuation);
        this.f16749e = gVar;
        this.f16750h = context;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d(this.f16749e, this.f16750h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        d dVar = (d) create((CoroutineScope) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        dVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        g gVar = this.f16749e;
        HoneySystemController.HoneyActivityData honeyActivityData = gVar.f16760j;
        if (honeyActivityData != null) {
            if (!k.d(honeyActivityData.getActivity().get(), this.f16750h)) {
                LogTagBuildersKt.info(gVar, "clear activity data");
                honeyActivityData.getIntentLauncher().b();
                honeyActivityData.getPermissionLauncher().b();
            }
            LogTagBuildersKt.info(gVar, "clear complete");
        }
        gVar.f16760j = null;
        return n.f17980a;
    }
}

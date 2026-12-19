package jd;

import android.content.ComponentName;
import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ i f15487e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ComponentName f15488h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(i iVar, ComponentName componentName, Continuation continuation) {
        super(2, continuation);
        this.f15487e = iVar;
        this.f15488h = componentName;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new h(this.f15487e, this.f15488h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        h hVar = (h) create((CoroutineScope) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        hVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        StringBuilder sb2 = new StringBuilder("sendSuggestedAppsLaunchTarget: ");
        ComponentName componentName = this.f15488h;
        sb2.append(componentName);
        String string = sb2.toString();
        i iVar = this.f15487e;
        LogTagBuildersKt.info(iVar, string);
        iVar.f15491i.getPredictionDataSource().sendSuggestedAppsLaunchTarget(componentName);
        return n.f17980a;
    }
}

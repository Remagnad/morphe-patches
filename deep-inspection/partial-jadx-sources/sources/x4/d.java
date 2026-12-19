package x4;

import com.android.quickstep.RecentsActivity;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.BackgroundManager;
import com.honeyspace.sdk.RecentScreen;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f25153e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ RecentsActivity f25154h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(RecentsActivity recentsActivity, Continuation continuation) {
        super(2, continuation);
        this.f25154h = recentsActivity;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        d dVar = new d(this.f25154h, continuation);
        dVar.f25153e = obj;
        return dVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        d dVar = (d) create((Integer) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        dVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        String str = "initReduceTransparency: " + ((Integer) this.f25153e);
        RecentsActivity recentsActivity = this.f25154h;
        LogTagBuildersKt.info(recentsActivity, str);
        BackgroundManager backgroundManager = recentsActivity.backgroundManager;
        if (backgroundManager != null) {
            backgroundManager.checkAndUpdateBackgroundEffect(recentsActivity.getResources(), recentsActivity.hashCode(), RecentScreen.Normal.INSTANCE, true);
            return n.f17980a;
        }
        k.Z("backgroundManager");
        throw null;
    }
}

package x8;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ClassicDexModeHelper;
import com.honeyspace.dexservice.SecondaryLauncher;
import gi.k;
import h8.y2;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ SecondaryLauncher f25242e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(SecondaryLauncher secondaryLauncher, Continuation continuation) {
        super(2, continuation);
        this.f25242e = secondaryLauncher;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new g(this.f25242e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        g gVar = (g) create((ClassicDexModeHelper.Mode) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        gVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        SecondaryLauncher secondaryLauncher = this.f25242e;
        LogTagBuildersKt.info(secondaryLauncher, "lifecycle_exitDex");
        y2 y2Var = secondaryLauncher.honeySpaceManagerContainer;
        if (y2Var != null) {
            y2Var.c(secondaryLauncher);
            return n.f17980a;
        }
        k.Z("honeySpaceManagerContainer");
        throw null;
    }
}

package ue;

import android.os.UserHandle;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f23852e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i f23853h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(i iVar, Continuation continuation) {
        super(2, continuation);
        this.f23853h = iVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        g gVar = new g(this.f23853h, continuation);
        gVar.f23852e = obj;
        return gVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        g gVar = (g) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        gVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        CoroutineScope coroutineScope = (CoroutineScope) this.f23852e;
        i iVar = this.f23853h;
        LogTagBuildersKt.info(iVar, "LongLiveApps onResult() called");
        ActivityManagerWrapper activityManagerWrapper = iVar.f23871l;
        gi.k.l(activityManagerWrapper, "am");
        List<UserHandle> userProfiles = iVar.f23873n.getUserProfiles();
        gi.k.l(userProfiles, "userManager.userProfiles");
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, iVar.f23867h, null, new f(iVar, i.j(iVar, activityManagerWrapper, i.i(iVar, userProfiles)), null), 2, null);
        return mm.n.f17980a;
    }
}

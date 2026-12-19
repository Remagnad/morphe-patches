package ue;

import android.os.UserHandle;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ i f23802e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(i iVar, Continuation continuation) {
        super(2, continuation);
        this.f23802e = iVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new a(this.f23802e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((a) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        i iVar = this.f23802e;
        ActivityManagerWrapper activityManagerWrapper = iVar.f23871l;
        gi.k.l(activityManagerWrapper, "am");
        List<UserHandle> userProfiles = iVar.f23873n.getUserProfiles();
        gi.k.l(userProfiles, "userManager.userProfiles");
        return i.j(iVar, activityManagerWrapper, i.i(iVar, userProfiles));
    }
}

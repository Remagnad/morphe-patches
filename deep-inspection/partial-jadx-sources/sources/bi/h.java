package bi;

import android.app.ActionBar;
import com.samsung.app.honeyspace.edge.appsedge.app.AppsEdgeSettings;
import com.sec.android.app.launcher.R;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f3830e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeSettings f3831h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(AppsEdgeSettings appsEdgeSettings, Continuation continuation) {
        super(2, continuation);
        this.f3831h = appsEdgeSettings;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        h hVar = new h(this.f3831h, continuation);
        hVar.f3830e = ((Number) obj).intValue();
        return hVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        h hVar = (h) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        hVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f3830e;
        AppsEdgeSettings appsEdgeSettings = this.f3831h;
        ActionBar actionBar = appsEdgeSettings.getActionBar();
        if (actionBar != null) {
            actionBar.setSubtitle(appsEdgeSettings.getString(R.string.settings_added, Boxing.boxInt(i6)));
        }
        return mm.n.f17980a;
    }
}

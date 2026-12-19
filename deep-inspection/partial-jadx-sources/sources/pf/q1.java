package pf;

import android.content.Context;
import android.content.Intent;
import android.widget.Toast;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import com.sec.android.app.launcher.R;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class q1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f20240e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20241h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q1(WorkspaceViewModel workspaceViewModel, Continuation continuation) {
        super(2, continuation);
        this.f20241h = workspaceViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        q1 q1Var = new q1(this.f20241h, continuation);
        q1Var.f20240e = obj;
        return q1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((q1) create((Intent) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        PairAppsItem pairAppsItemCreateItem;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Intent intent = (Intent) this.f20240e;
        int intExtra = intent.getIntExtra(PairAppsItem.EXTRA_PAIRAPP_ADD_APP_PAIR_TO, -1);
        mm.n nVar = mm.n.f17980a;
        if (intExtra == 1 && (pairAppsItemCreateItem = PairAppsItem.Companion.createItem(intent, -1)) != null) {
            WorkspaceViewModel workspaceViewModel = this.f20241h;
            Context context = workspaceViewModel.f7577e;
            Toast.makeText(context, context.getResources().getString(R.string.add_pair_added_on_home_screen), 0).show();
            WorkspaceViewModel.w(workspaceViewModel, uh.a.O(pairAppsItemCreateItem), workspaceViewModel.P(), false, false, null, null, 124);
        }
        return nVar;
    }
}

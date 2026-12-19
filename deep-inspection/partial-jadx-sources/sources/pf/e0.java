package pf;

import android.graphics.Point;
import androidx.lifecycle.viewmodel.CreationExtras;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.Honey;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class e0 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20050e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f20051h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f20052i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ e0(int i6, Object obj, Object obj2) {
        super(0);
        this.f20050e = i6;
        this.f20051h = obj;
        this.f20052i = obj2;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        CreationExtras creationExtras;
        mm.n nVar = mm.n.f17980a;
        switch (this.f20050e) {
            case 0:
                invoke();
                return nVar;
            case 1:
                um.a aVar = (um.a) this.f20051h;
                if (aVar != null && (creationExtras = (CreationExtras) aVar.mo181invoke()) != null) {
                    return creationExtras;
                }
                CreationExtras defaultViewModelCreationExtras = ((androidx.activity.i) this.f20052i).getDefaultViewModelCreationExtras();
                gi.k.l(defaultViewModelCreationExtras, "this.defaultViewModelCreationExtras");
                return defaultViewModelCreationExtras;
            default:
                invoke();
                return nVar;
        }
    }

    public final void invoke() {
        int i6 = this.f20050e;
        Object obj = this.f20052i;
        Object obj2 = this.f20051h;
        switch (i6) {
            case 0:
                WorkspaceViewModel workspaceViewModel = (WorkspaceViewModel) obj2;
                LogTagBuildersKt.info(workspaceViewModel, "start grid change");
                workspaceViewModel.f7578e0.clear();
                workspaceViewModel.C1.setValue((Point) obj);
                break;
            default:
                hj.m0 m0Var = (hj.m0) obj2;
                Honey honey = m0Var.f13773q;
                if (honey != null) {
                    HoneyPot.removeHoney$default(m0Var.f13764h, honey, false, 2, null);
                }
                m0Var.f13773q = null;
                ((yi.i) ((Honey) obj)).A = null;
                break;
        }
    }
}

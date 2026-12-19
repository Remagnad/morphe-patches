package s9;

import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.view.View;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.postposition.PostPositionActionType;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.ArrayList;
import java.util.List;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final class d0 extends kotlin.jvm.internal.k implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22128e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f22129h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f22130i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f22131j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ d0(Object obj, Object obj2, int i6, Object obj3) {
        super(2);
        this.f22128e = i6;
        this.f22129h = obj;
        this.f22130i = obj2;
        this.f22131j = obj3;
    }

    public final void a(PostPositionActionType postPositionActionType, int i6) {
        int i10 = this.f22128e;
        Object obj = this.f22131j;
        Object obj2 = this.f22130i;
        Object obj3 = this.f22129h;
        switch (i10) {
            case 1:
                gi.k.m(postPositionActionType, "operationType");
                ApplistViewModel applistViewModel = (ApplistViewModel) obj3;
                LogTagBuildersKt.info(applistViewModel, "PostPosition RESULT : " + ((String) obj2) + ", " + postPositionActionType + ", " + i6);
                int i11 = ma.g.f17610a[postPositionActionType.ordinal()];
                if (i11 == 1) {
                    ApplistViewModel.a(applistViewModel, i6);
                    break;
                } else if (i11 == 2) {
                    int id2 = ((ha.c) obj).f12930e.getId();
                    List listW0 = nm.m.W0(applistViewModel.D);
                    HoneyDataSource honeyDataSource = applistViewModel.f6665l;
                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(applistViewModel), null, null, new ma.f(honeyDataSource.getHoneyData(i6), applistViewModel, new ArrayList(), listW0, id2, honeyDataSource.getHoneyData(id2), null), 3, null);
                    break;
                }
                break;
            default:
                gi.k.m(postPositionActionType, "operationType");
                WorkspaceViewModel workspaceViewModel = (WorkspaceViewModel) obj3;
                LogTagBuildersKt.info(workspaceViewModel, "PostPosition RESULT : " + ((String) obj2) + ", " + postPositionActionType + ", " + i6);
                int i12 = pf.s.f20253a[postPositionActionType.ordinal()];
                if (i12 == 1) {
                    lf.b0 b0Var = (lf.b0) obj;
                    int id3 = b0Var.f16896m.getId();
                    workspaceViewModel.getClass();
                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(workspaceViewModel), null, null, new pf.t(workspaceViewModel, id3, b0Var, null), 3, null);
                    break;
                } else if (i12 == 2) {
                    lf.b0 b0Var2 = (lf.b0) obj;
                    HoneyDataSource honeyDataSource2 = workspaceViewModel.f7618t;
                    ItemData honeyData = honeyDataSource2.getHoneyData(i6);
                    if (honeyData != null) {
                        ItemGroupData honeyGroupData = honeyDataSource2.getHoneyGroupData(honeyData.getContainerId());
                        Integer numValueOf = honeyGroupData != null ? Integer.valueOf(honeyGroupData.getId()) : null;
                        int positionX = honeyData.getPositionX();
                        int positionY = honeyData.getPositionY();
                        if (numValueOf != null) {
                            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(workspaceViewModel), null, null, new pf.k0(workspaceViewModel, i6, honeyData, numValueOf, positionX, positionY, b0Var2, null), 3, null);
                        }
                    }
                    break;
                } else if (i12 == 3) {
                    workspaceViewModel.s(((lf.b0) obj).f16896m.getId(), i6);
                    break;
                } else if (i12 == 4) {
                    ((jf.q) workspaceViewModel.f7588j).i((lf.b0) obj, "postPosition no action");
                    break;
                }
                break;
        }
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f22128e) {
            case 0:
                View view = (View) obj;
                gi.k.m(view, "v");
                gi.k.m((u9.c) obj2, "cardItem");
                i9.c cVar = i9.c.f14208e;
                Object obj3 = this.f22129h;
                cVar.f("109", ((c9.a0) ((c9.i0) obj3)).f4175m == 2 ? "tag" : "history");
                Object obj4 = this.f22130i;
                i0 i0Var = (i0) obj4;
                e eVar = i0Var.f22182i;
                String str = ((c9.w0) this.f22131j).f4268a;
                eVar.getClass();
                gi.k.m(str, "informantKey");
                eVar.f22143r.a(str, true);
                try {
                    c9.i0 i0Var2 = (c9.i0) obj3;
                    Intent intent = ((c9.i0) obj3).f4212i;
                    Context context = view.getContext();
                    gi.k.l(context, "v.context");
                    uh.a.N(i0Var2, intent, context, ((i0) obj4).f22182i);
                } catch (ActivityNotFoundException e3) {
                    LogTagBuildersKt.info(i0Var, "Activity not found : " + e3.getMessage());
                }
                break;
            case 1:
                a((PostPositionActionType) obj, ((Number) obj2).intValue());
                break;
            default:
                a((PostPositionActionType) obj, ((Number) obj2).intValue());
                break;
        }
        return nVar;
        return nVar;
    }
}

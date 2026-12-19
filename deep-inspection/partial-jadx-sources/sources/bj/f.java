package bj;

import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.Outcome;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.Item;
import com.samsung.app.honeyspace.edge.appsedge.ui.folder.viewmodel.AppsEdgeFolderViewModel;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;
import ui.i;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f3869e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeFolderViewModel f3870h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f3871i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(AppsEdgeFolderViewModel appsEdgeFolderViewModel, int i6, Continuation continuation) {
        super(2, continuation);
        this.f3870h = appsEdgeFolderViewModel;
        this.f3871i = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        f fVar = new f(this.f3870h, this.f3871i, continuation);
        fVar.f3869e = obj;
        return fVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        f fVar = (f) create((Outcome) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        fVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        int color;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Outcome outcome = (Outcome) this.f3869e;
        boolean z2 = outcome instanceof Outcome.Success;
        int i6 = this.f3871i;
        AppsEdgeFolderViewModel appsEdgeFolderViewModel = this.f3870h;
        if (z2) {
            Item item = (Item) ((Outcome.Success) outcome).getData();
            if (item != null && item.getData().f24125c == 2) {
                i data = item.getData();
                appsEdgeFolderViewModel.getClass();
                if (data.f24131i == 8) {
                    color = data.f24130h;
                } else {
                    int i10 = data.f24130h;
                    if (i10 == 5) {
                        color = 0;
                    } else {
                        if (i10 <= 0) {
                            i10 = 0;
                        }
                        color = appsEdgeFolderViewModel.f7762z0.getColor(i10);
                    }
                }
                if (appsEdgeFolderViewModel.f13085q != color) {
                    appsEdgeFolderViewModel.f13085q = color;
                }
                i data2 = item.getData();
                MutableLiveData mutableLiveData = appsEdgeFolderViewModel.f13093u;
                if (!k.d(mutableLiveData.getValue(), data2.f24129g)) {
                    mutableLiveData.setValue(data2.f24129g);
                }
                LogTagBuildersKt.info(appsEdgeFolderViewModel, "load folder success : id=" + i6);
            }
        } else if (outcome instanceof Outcome.Failure) {
            LogTagBuildersKt.errorInfo(appsEdgeFolderViewModel, "load folder failed : id=" + i6 + " " + ((Outcome.Failure) outcome).getE());
        }
        return n.f17980a;
    }
}

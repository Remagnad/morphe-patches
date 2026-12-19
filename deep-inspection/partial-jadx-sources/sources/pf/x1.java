package pf;

import android.graphics.Point;
import androidx.databinding.ObservableArrayList;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.Outcome;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class x1 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Outcome f20322e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20323h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x1(Outcome outcome, WorkspaceViewModel workspaceViewModel) {
        super(0);
        this.f20322e = outcome;
        this.f20323h = workspaceViewModel;
    }

    /* JADX WARN: Code duplicated, block: B:51:0x0154  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        boolean z2;
        Outcome.PartialComplete partialComplete = (Outcome.PartialComplete) this.f20322e;
        boolean firstLoadingComplete = partialComplete.getFirstLoadingComplete();
        String str = "page complete " + partialComplete.getRank() + ", " + firstLoadingComplete;
        WorkspaceViewModel workspaceViewModel = this.f20323h;
        LogTagBuildersKt.info(workspaceViewModel, str);
        boolean z3 = workspaceViewModel.X1;
        ArrayList arrayList = workspaceViewModel.f7586i0;
        ObservableArrayList observableArrayList = workspaceViewModel.f7578e0;
        if (z3) {
            observableArrayList.addAll(arrayList);
        } else {
            int rank = partialComplete.getRank();
            Point point = (Point) workspaceViewModel.D1.getValue();
            if (point != null) {
                ArrayList<lf.i0> arrayList2 = new ArrayList();
                for (Object obj : arrayList) {
                    if (((lf.i0) obj).c() == workspaceViewModel.Y(rank)) {
                        arrayList2.add(obj);
                    }
                }
                int iMax = point.x;
                int iMax2 = point.y;
                for (lf.i0 i0Var : arrayList2) {
                    iMax = Integer.max(iMax, i0Var.getSpanX() + i0Var.d());
                    iMax2 = Integer.max(iMax2, i0Var.getSpanY() + i0Var.e());
                }
                int i6 = point.x;
                if (iMax == i6 && iMax2 == point.y) {
                    z2 = false;
                } else {
                    StringBuilder sbS = android.support.v4.media.e.s("handleOutsidePageItems current grid : ", i6, " x ", point.y, " , item grid : ");
                    sbS.append(iMax);
                    sbS.append(" x ");
                    sbS.append(iMax2);
                    LogTagBuildersKt.info(workspaceViewModel, sbS.toString());
                    Point point2 = new Point(iMax, iMax2);
                    mf.b bVar = workspaceViewModel.f7588j;
                    z2 = false;
                    ArrayList arrayListD = new a(arrayList2, point2, bVar, null).d(workspaceViewModel.f7577e, point, false);
                    ArrayList arrayList3 = new ArrayList();
                    for (Object obj2 : arrayListD) {
                        if (((lf.i0) obj2).c() == workspaceViewModel.Y(rank)) {
                            arrayList3.add(obj2);
                        }
                    }
                    Iterator it = arrayList3.iterator();
                    while (it.hasNext()) {
                        ((jf.q) bVar).D((lf.i0) it.next());
                    }
                    ArrayList arrayList4 = new ArrayList();
                    for (Object obj3 : arrayListD) {
                        if (((lf.i0) obj3).c() != workspaceViewModel.Y(rank)) {
                            arrayList4.add(obj3);
                        }
                    }
                    Iterator it2 = arrayList4.iterator();
                    while (it2.hasNext()) {
                        ((lf.i0) it2.next()).f(-1);
                    }
                }
            } else {
                z2 = false;
            }
            ArrayList arrayList5 = new ArrayList();
            for (Object obj4 : arrayList) {
                if (((lf.i0) obj4).c() == workspaceViewModel.Y(partialComplete.getRank()) ? true : z2) {
                    arrayList5.add(obj4);
                }
            }
            observableArrayList.addAll(arrayList5);
        }
        LogTagBuildersKt.info(workspaceViewModel, "page complete " + workspaceViewModel.Z1.f20170b + " " + firstLoadingComplete);
        if (workspaceViewModel.Z1.f20170b == mf.a.ONLY_DEFAULT && firstLoadingComplete) {
            LogTagBuildersKt.info(workspaceViewModel, "load except default");
            workspaceViewModel.F.runTheRest(new com.honeyspace.ui.common.widget.a(18, workspaceViewModel));
        }
        return mm.n.f17980a;
    }
}

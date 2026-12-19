package pf;

import android.graphics.Point;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.SpannableItem;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class x0 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20314e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f20315h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Point f20316i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Point f20317j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Point f20318k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.v f20319l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ DragItem f20320m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ int f20321n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x0(WorkspaceViewModel workspaceViewModel, int i6, Point point, Point point2, Point point3, kotlin.jvm.internal.v vVar, DragItem dragItem, int i10) {
        super(1);
        this.f20314e = workspaceViewModel;
        this.f20315h = i6;
        this.f20316i = point;
        this.f20317j = point2;
        this.f20318k = point3;
        this.f20319l = vVar;
        this.f20320m = dragItem;
        this.f20321n = i10;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        lf.i0 i0Var = (lf.i0) obj;
        gi.k.m(i0Var, "it");
        int[] iArr = new int[2];
        WorkspaceViewModel workspaceViewModel = this.f20314e;
        int i6 = this.f20315h;
        Point point = this.f20316i;
        int i10 = point.x;
        int i11 = point.y;
        Point point2 = this.f20317j;
        boolean zQ = workspaceViewModel.Q(iArr, i6, i10, i11, point2.x, point2.y, this.f20318k, true);
        WorkspaceViewModel workspaceViewModel2 = this.f20314e;
        kotlin.jvm.internal.v vVar = this.f20319l;
        if (zQ) {
            vVar.f16615e = true;
            Point point3 = new Point(iArr[0], iArr[1]);
            workspaceViewModel2.getClass();
            int i12 = point3.x;
            if (i12 != -1 && point3.y != -1) {
                i0Var.g(i12);
                i0Var.h(point3.y);
                if (i0Var instanceof SpannableItem) {
                    i0Var.setSpanX(point2.x);
                    i0Var.setSpanY(point2.y);
                }
                i0Var.f(this.f20315h);
                LogTagBuildersKt.info(workspaceViewModel2, "add drop item to items to " + i0Var.d() + ", " + i0Var.e());
            }
            workspaceViewModel2.Z0.add(i0Var);
            ((jf.q) workspaceViewModel2.f7588j).D(i0Var);
        } else if (vVar.f16615e) {
            WorkspaceViewModel.w(workspaceViewModel2, uh.a.O(this.f20320m.getItem()), this.f20321n, true, false, null, null, 120);
        } else {
            WorkspaceViewModel.l(workspaceViewModel2);
        }
        return mm.n.f17980a;
    }
}

package ne;

import androidx.dynamicanimation.animation.q;
import androidx.recyclerview.widget.RecyclerView;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import gi.k;
import ie.f0;
import java.util.List;
import mm.j;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends a implements LogTag {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final um.c f18178j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f18179k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f18180l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f18181m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final j f18182n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(RecyclerView recyclerView, f0 f0Var) {
        super(recyclerView);
        k.m(recyclerView, "view");
        this.f18178j = f0Var;
        this.f18179k = "ListSnapScrollHelper";
        this.f18182n = k.G(new b(recyclerView, 0));
    }

    @Override // ne.a
    public final boolean b(int i6, int i10) {
        q qVar;
        RecyclerView recyclerView = this.f18173e;
        if (recyclerView.getChildCount() == 0) {
            LogTagBuildersKt.info(this, "return false : childCount 0");
            return false;
        }
        int pageSpacing = ((RecentStyler) this.f18182n.getValue()).getRecent().getValue().getPageSpacing() + recyclerView.getChildAt(0).getWidth();
        int iComputeHorizontalScrollOffset = recyclerView.computeHorizontalScrollOffset();
        float f10 = i6;
        re.b bVar = re.b.f21652f;
        if (bVar == null) {
            k.Z("instance");
            throw null;
        }
        int iC = c(iComputeHorizontalScrollOffset / pageSpacing, (int) (f10 / bVar.f21653a));
        int iComputeHorizontalScrollRange = recyclerView.computeHorizontalScrollRange() - recyclerView.computeHorizontalScrollExtent();
        this.f18181m = i6;
        int i11 = iC * pageSpacing;
        if (i6 >= 0) {
            i11 -= iComputeHorizontalScrollRange * 2;
        }
        this.f18180l = i11 + iComputeHorizontalScrollOffset;
        TaskListViewModel taskListViewModel = this.f18174h;
        if (taskListViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        List list = (List) taskListViewModel.f().getValue();
        if (list == null) {
            return true;
        }
        int size = list.size();
        int iK = k9.c.k(k9.c.k(iC, 0, size - 1) * pageSpacing, 0, iComputeHorizontalScrollRange);
        this.f18175i.b(iComputeHorizontalScrollOffset, 0, i6, i10, size * pageSpacing, 0, new com.honeyspace.ui.common.widget.a(14, this));
        f fVar = (f) this.f18175i.f4108c;
        fVar.f18189c = iK;
        if (fVar.f18200n == 3 && (qVar = fVar.f18208v) != null) {
            qVar.k(iK);
        }
        fVar.f18196j = fVar.f18189c - fVar.f18187a;
        fVar.f18197k = false;
        recyclerView.invalidate();
        return true;
    }

    @Override // ne.a
    public final void d() {
        int i6 = this.f18181m;
        um.c cVar = this.f18178j;
        RecyclerView recyclerView = this.f18173e;
        if (i6 < 0 && this.f18180l < 0 && recyclerView.computeHorizontalScrollOffset() == 0) {
            cVar.invoke(Integer.valueOf(this.f18180l * 3));
            e();
            return;
        }
        int iComputeHorizontalScrollRange = recyclerView.computeHorizontalScrollRange() - recyclerView.computeHorizontalScrollExtent();
        if (this.f18181m <= 0 || this.f18180l <= 0 || recyclerView.computeHorizontalScrollOffset() != iComputeHorizontalScrollRange) {
            return;
        }
        cVar.invoke(Integer.valueOf(this.f18180l * 3));
        e();
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f18179k;
    }
}

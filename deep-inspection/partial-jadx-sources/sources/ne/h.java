package ne;

import androidx.dynamicanimation.animation.q;
import androidx.recyclerview.widget.RecyclerView;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.sec.android.app.launcher.R;
import gi.k;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends a implements LogTag {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f18213j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(RecyclerView recyclerView) {
        super(recyclerView);
        k.m(recyclerView, "view");
        this.f18213j = "VerticalSnapScrollHelper";
        c6.a aVar = this.f18175i;
        Object obj = aVar.f4108c;
        ((f) obj).w = true;
        Object obj2 = aVar.f4109d;
        ((f) obj2).w = true;
        ((f) obj).f18209x = true;
        ((f) obj2).f18209x = true;
    }

    @Override // ne.a
    public final boolean b(int i6, int i10) {
        q qVar;
        RecyclerView recyclerView = this.f18173e;
        if (recyclerView.getChildCount() == 0) {
            LogTagBuildersKt.info(this, "return false : childCount 0");
            return false;
        }
        int height = recyclerView.getChildAt(0).getHeight() + recyclerView.getResources().getDimensionPixelSize(R.dimen.vertical_list_page_spacing);
        int iComputeVerticalScrollOffset = recyclerView.computeVerticalScrollOffset();
        float f10 = i10;
        re.b bVar = re.b.f21652f;
        if (bVar == null) {
            k.Z("instance");
            throw null;
        }
        int iC = c(iComputeVerticalScrollOffset / height, (int) (f10 / bVar.f21653a));
        int iComputeVerticalScrollRange = recyclerView.computeVerticalScrollRange() - recyclerView.computeVerticalScrollExtent();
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
        int iK = k9.c.k(k9.c.k(iC, 0, size - 1) * height, 0, iComputeVerticalScrollRange);
        this.f18175i.b(0, iComputeVerticalScrollOffset, i6, i10, 0, height * size, null);
        f fVar = (f) this.f18175i.f4109d;
        fVar.f18189c = iK;
        if (fVar.f18200n == 3 && (qVar = fVar.f18208v) != null) {
            qVar.k(iK);
        }
        fVar.f18196j = fVar.f18189c - fVar.f18187a;
        fVar.f18197k = false;
        recyclerView.invalidate();
        return true;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f18213j;
    }
}

package ie;

import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.c2;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends c2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f14316a;

    public b(int i6) {
        this.f14316a = i6;
    }

    @Override // androidx.recyclerview.widget.c2
    public final void a(RecyclerView recyclerView, int i6) {
        gi.k.m(recyclerView, "recyclerView");
        if (i6 == 0) {
            recyclerView.removeOnScrollListener(this);
            f fVar = (f) recyclerView;
            TaskView taskViewL = fVar.l(this.f14316a);
            if (taskViewL != null) {
                fVar.p(taskViewL);
            }
        }
    }
}

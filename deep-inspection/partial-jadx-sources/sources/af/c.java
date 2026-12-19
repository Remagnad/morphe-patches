package af;

import android.view.KeyEvent;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.ui.honeypots.taskswitcher.viewmodel.TaskSwitcherViewModel;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class c implements View.OnKeyListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f413e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ LogTag f414h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f415i;

    public /* synthetic */ c(LogTag logTag, Object obj, int i6) {
        this.f413e = i6;
        this.f414h = logTag;
        this.f415i = obj;
    }

    @Override // android.view.View.OnKeyListener
    public final boolean onKey(View view, int i6, KeyEvent keyEvent) {
        int i10 = this.f413e;
        Object obj = this.f415i;
        LogTag logTag = this.f414h;
        switch (i10) {
            case 0:
                g gVar = (g) logTag;
                e eVar = (e) obj;
                k.m(gVar, "this$0");
                k.m(eVar, "$holder");
                if (gVar.getItemCount() == 1) {
                    return false;
                }
                if (i6 != 22 && i6 != 61 && i6 != 21) {
                    return false;
                }
                int absoluteAdapterPosition = eVar.getAbsoluteAdapterPosition();
                if (keyEvent.getAction() == 0) {
                    int itemCount = gVar.getItemCount();
                    RecyclerView recyclerView = gVar.f427k;
                    k.j(recyclerView);
                    TaskSwitcherViewModel taskSwitcherViewModel = gVar.f423e;
                    taskSwitcherViewModel.getClass();
                    if (i6 == 21) {
                        taskSwitcherViewModel.b(absoluteAdapterPosition, itemCount, 2, recyclerView);
                    } else if (i6 == 22) {
                        taskSwitcherViewModel.b(absoluteAdapterPosition, itemCount, 1, recyclerView);
                    } else if (i6 == 61) {
                        taskSwitcherViewModel.b(absoluteAdapterPosition, itemCount, keyEvent.isShiftPressed() ? 2 : 1, recyclerView);
                    }
                }
                return true;
            default:
                j jVar = (j) logTag;
                xe.c cVar = (xe.c) obj;
                k.m(jVar, "this$0");
                if (jVar.a().getItemCount() == 1) {
                    return false;
                }
                if (i6 != 22 && i6 != 61 && i6 != 21) {
                    return false;
                }
                if (keyEvent.getAction() == 0) {
                    cVar.f25628i.smoothScrollToPosition(jVar.a().f428l);
                }
                return true;
        }
    }
}

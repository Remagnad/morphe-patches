package ie;

import androidx.recyclerview.widget.RecyclerView;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class f0 extends kotlin.jvm.internal.j implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f14359e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f0(int i6, Object obj) {
        super(1, obj, j0.class, "superFling", "superFling(I)Z");
        this.f14359e = i6;
        if (i6 == 1) {
            super(1, obj, TaskView.class, "setContentDescription", "setContentDescription(Ljava/lang/CharSequence;)V");
            return;
        }
        if (i6 == 2) {
            super(1, obj, TaskView.class, "handleTaskLaunchProgress", "handleTaskLaunchProgress(F)V");
            return;
        }
        if (i6 == 3) {
            super(1, obj, TaskViewModel.class, "handleSubViewsFullscreenProgress", "handleSubViewsFullscreenProgress(F)V");
            return;
        }
        if (i6 == 4) {
            super(1, obj, u0.class, "onItemSwipeHorizontally", "onItemSwipeHorizontally(I)V");
        } else if (i6 != 5) {
        } else {
            super(1, obj, u0.class, "isLockedTask", "isLockedTask(I)Z");
        }
    }

    public final Boolean a(int i6) {
        switch (this.f14359e) {
            case 0:
                return Boolean.valueOf(((j0) this.receiver).z(i6));
            default:
                return Boolean.valueOf(((u0) this.receiver).c(i6));
        }
    }

    public final void b(float f10) {
        switch (this.f14359e) {
            case 2:
                TaskView taskView = (TaskView) this.receiver;
                int i6 = TaskView.f7292v;
                f recentsView = taskView.getRecentsView();
                if (recentsView != null) {
                    recentsView.b(f10);
                }
                TaskViewModel taskViewModel = taskView.f7298l;
                if (taskViewModel != null) {
                    taskViewModel.c(f10);
                }
                break;
            default:
                ((TaskViewModel) this.receiver).c(f10);
                break;
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f14359e) {
            case 0:
                return a(((Number) obj).intValue());
            case 1:
                ((TaskView) this.receiver).setContentDescription((CharSequence) obj);
                return nVar;
            case 2:
                b(((Number) obj).floatValue());
                return nVar;
            case 3:
                b(((Number) obj).floatValue());
                return nVar;
            case 4:
                int iIntValue = ((Number) obj).intValue();
                u0 u0Var = (u0) this.receiver;
                ArrayList arrayList = u0Var.f14494o;
                u0Var.f14487h.n(((ee.b) arrayList.get(iIntValue)).f9705a, true);
                if (u0Var.f14490k.isAccessibilityEnabled()) {
                    u0Var.b(((ee.b) arrayList.get(iIntValue)).f9705a);
                }
                arrayList.remove(iIntValue);
                u0Var.notifyItemRemoved(iIntValue);
                u0Var.notifyItemRangeChanged(0, u0Var.getItemCount());
                RecyclerView recyclerView = u0Var.f14495p;
                if (recyclerView == null) {
                    gi.k.Z("recentsView");
                    throw null;
                }
                recyclerView.invalidateItemDecorations();
                if (u0Var.getItemCount() == 0 && u0Var.d()) {
                    um.a aVar = u0Var.f14502x;
                    if (aVar == null) {
                        gi.k.Z("finishRecentsScreen");
                        throw null;
                    }
                    aVar.mo181invoke();
                }
                return nVar;
            default:
                return a(((Number) obj).intValue());
        }
    }
}

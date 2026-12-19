package xe;

import android.util.SparseIntArray;
import android.util.TypedValue;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.recyclerview.widget.RecyclerView;
import com.honeyspace.ui.honeypots.taskswitcher.viewmodel.TaskSwitcherViewModel;
import com.sec.android.app.launcher.R;
import gi.k;
import java.util.List;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends c {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final SparseIntArray f25632o;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f25633n;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f25632o = sparseIntArray;
        sparseIntArray.put(R.id.recents_empty_text, 3);
        sparseIntArray.put(R.id.task_switcher_scroll_view, 4);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public d(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 5, (ViewDataBinding.IncludedLayouts) null, f25632o);
        super(dataBindingComponent, view, (LinearLayout) objArrMapBindings[1], (LinearLayout) objArrMapBindings[0], (RecyclerView) objArrMapBindings[4], (FrameLayout) objArrMapBindings[2]);
        this.f25633n = -1L;
        this.f25626e.setTag(null);
        this.f25627h.setTag(null);
        this.f25629j.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // xe.c
    public final void c(af.a aVar) {
        this.f25630k = aVar;
        synchronized (this) {
            this.f25633n |= 2;
        }
        notifyPropertyChanged(40);
        super.requestRebind();
    }

    @Override // xe.c
    public final void d(TaskSwitcherViewModel taskSwitcherViewModel) {
        this.f25631l = taskSwitcherViewModel;
        synchronized (this) {
            this.f25633n |= 4;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:45:0x0071  */
    /* JADX WARN: Code duplicated, block: B:48:0x0082  */
    /* JADX WARN: Code duplicated, block: B:51:0x0097  */
    /* JADX WARN: Code duplicated, block: B:53:0x00a1  */
    /* JADX WARN: Code duplicated, block: B:54:0x00a8  */
    /* JADX WARN: Code duplicated, block: B:57:0x00b2  */
    /* JADX WARN: Code duplicated, block: B:64:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:65:? A[RETURN, SYNTHETIC] */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int i6;
        int size;
        int i10;
        int i11;
        FrameLayout frameLayout;
        long j11;
        long j12;
        synchronized (this) {
            j10 = this.f25633n;
            this.f25633n = 0L;
        }
        af.a aVar = this.f25630k;
        TaskSwitcherViewModel taskSwitcherViewModel = this.f25631l;
        if ((j10 & 15) != 0) {
            af.b bVar = aVar != null ? aVar.f408a : null;
            StateFlow stateFlow = taskSwitcherViewModel != null ? taskSwitcherViewModel.f7379l : null;
            ViewDataBindingKtx.updateStateFlowRegistration(this, 0, stateFlow);
            i6 = bVar != null ? bVar.f410b : 0;
            List list = stateFlow != null ? (List) stateFlow.getValue() : null;
            size = list != null ? list.size() : 0;
            long j13 = j10 & 13;
            if (j13 != 0) {
                boolean z2 = size > 0;
                if (j13 != 0) {
                    if (z2) {
                        j11 = j10 | 32;
                        j12 = 128;
                    } else {
                        j11 = j10 | 16;
                        j12 = 64;
                    }
                    j10 = j11 | j12;
                }
                i10 = 8;
                i11 = z2 ? 0 : 8;
                if (!z2) {
                    i10 = 0;
                }
            }
            if ((13 & j10) != 0) {
                this.f25626e.setVisibility(i10);
                this.f25629j.setVisibility(i11);
            }
            if ((8 & j10) != 0) {
                LinearLayout linearLayout = this.f25627h;
                hi.a.g(linearLayout, linearLayout.getResources().getDimension(R.dimen.task_switcher_bg_corner_radius));
            }
            if ((j10 & 15) != 0) {
                frameLayout = this.f25629j;
                k.m(frameLayout, "view");
                if (size > 4) {
                    frameLayout.getLayoutParams().width = i6;
                } else {
                    frameLayout.getLayoutParams().width = -2;
                }
                if (size <= 3) {
                    int iApplyDimension = (int) TypedValue.applyDimension(1, 30.0f, frameLayout.getResources().getDisplayMetrics());
                    frameLayout.setPadding(iApplyDimension, 0, iApplyDimension, 0);
                }
            }
        }
        i6 = 0;
        size = 0;
        i10 = 0;
        i11 = 0;
        if ((13 & j10) != 0) {
            this.f25626e.setVisibility(i10);
            this.f25629j.setVisibility(i11);
        }
        if ((8 & j10) != 0) {
            LinearLayout linearLayout2 = this.f25627h;
            hi.a.g(linearLayout2, linearLayout2.getResources().getDimension(R.dimen.task_switcher_bg_corner_radius));
        }
        if ((j10 & 15) != 0) {
            frameLayout = this.f25629j;
            k.m(frameLayout, "view");
            if (size > 4) {
                frameLayout.getLayoutParams().width = i6;
            } else {
                frameLayout.getLayoutParams().width = -2;
            }
            if (size <= 3) {
                int iApplyDimension2 = (int) TypedValue.applyDimension(1, 30.0f, frameLayout.getResources().getDisplayMetrics());
                frameLayout.setPadding(iApplyDimension2, 0, iApplyDimension2, 0);
            }
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f25633n != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f25633n = 8L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 != 0) {
            return false;
        }
        if (i10 != 0) {
            return false;
        }
        synchronized (this) {
            this.f25633n |= 1;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (40 == i6) {
            c((af.a) obj);
        } else {
            if (67 != i6) {
                return false;
            }
            d((TaskSwitcherViewModel) obj);
        }
        return true;
    }
}

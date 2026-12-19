package de;

import android.content.ComponentName;
import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewStub;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewStubProxy;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import com.sec.android.app.launcher.R;
import java.time.Duration;
import java.util.List;
import w8.h0;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends i {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final ViewDataBinding.IncludedLayouts f8792q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final SparseIntArray f8793r;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public long f8794p;

    static {
        ViewDataBinding.IncludedLayouts includedLayouts = new ViewDataBinding.IncludedLayouts(5);
        f8792q = includedLayouts;
        includedLayouts.setIncludes(0, new String[]{"digital_well_being_layout"}, new int[]{4}, new int[]{R.layout.digital_well_being_layout});
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8793r = sparseIntArray;
        sparseIntArray.put(R.id.task_scene, 2);
        sparseIntArray.put(R.id.icon, 3);
        sparseIntArray.put(R.id.task_lock_stub, 1);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public j(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 5, f8792q, f8793r);
        super(dataBindingComponent, view, (c) objArrMapBindings[4], (View) objArrMapBindings[3], new ViewStubProxy((ViewStub) objArrMapBindings[1]), (View) objArrMapBindings[2], (TaskView) objArrMapBindings[0]);
        this.f8794p = -1L;
        setContainedBinding(this.f8784e);
        this.f8786i.setContainingBinding(this);
        this.f8788k.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // de.i
    public final void c(ee.b bVar) {
        this.f8791n = bVar;
        synchronized (this) {
            this.f8794p |= 64;
        }
        notifyPropertyChanged(56);
        super.requestRebind();
    }

    @Override // de.i
    public final void d(TaskListViewModel taskListViewModel) {
        this.f8790m = taskListViewModel;
        synchronized (this) {
            this.f8794p |= 32;
        }
        notifyPropertyChanged(57);
        super.requestRebind();
    }

    @Override // de.i
    public final void e(TaskViewModel taskViewModel) {
        this.f8789l = taskViewModel;
        synchronized (this) {
            this.f8794p |= 16;
        }
        notifyPropertyChanged(60);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:39:0x007d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:40:0x007f  */
    /* JADX WARN: Code duplicated, block: B:41:0x0082  */
    /* JADX WARN: Code duplicated, block: B:43:0x0086 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:44:0x0088  */
    /* JADX WARN: Code duplicated, block: B:45:0x008a  */
    /* JADX WARN: Code duplicated, block: B:46:0x008f  */
    /* JADX WARN: Code duplicated, block: B:49:0x0097 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:50:0x0099  */
    /* JADX WARN: Code duplicated, block: B:51:0x009c  */
    /* JADX WARN: Code duplicated, block: B:53:0x00a0 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:54:0x00a2  */
    /* JADX WARN: Code duplicated, block: B:55:0x00a7  */
    /* JADX WARN: Code duplicated, block: B:56:0x00aa  */
    /* JADX WARN: Code duplicated, block: B:66:0x00cb  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        float fSafeUnbox;
        int i6;
        boolean z2;
        boolean z3;
        String packageName;
        Duration duration;
        boolean zSafeUnbox;
        long j11;
        long j12;
        ComponentName topComponent;
        Task.TaskKey key;
        synchronized (this) {
            j10 = this.f8794p;
            this.f8794p = 0L;
        }
        TaskViewModel taskViewModel = this.f8789l;
        TaskListViewModel taskListViewModel = this.f8790m;
        ee.b bVar = this.f8791n;
        if ((j10 & 164) != 0) {
            MutableLiveData mutableLiveData = taskListViewModel != null ? taskListViewModel.A : null;
            updateLiveDataRegistration(2, mutableLiveData);
            fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Float) mutableLiveData.getValue() : null);
        } else {
            fSafeUnbox = 0.0f;
        }
        int i10 = 0;
        if ((195 & j10) != 0) {
            if ((j10 & 192) != 0) {
                List list = bVar != null ? bVar.f9705a : null;
                Task task = list != null ? (Task) list.get(0) : null;
                if (task != null) {
                    key = task.getKey();
                    topComponent = task.getTopComponent();
                } else {
                    topComponent = null;
                    key = null;
                }
                i6 = key != null ? key.userId : 0;
                packageName = topComponent != null ? topComponent.getPackageName() : null;
                j11 = j10 & 193;
                if (j11 != 0) {
                    if (bVar != null) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                    if (j11 != 0) {
                        if (z2) {
                            j10 |= QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED;
                        } else {
                            j10 |= 4096;
                        }
                    }
                } else {
                    z2 = false;
                }
                j12 = j10 & 194;
                if (j12 != 0) {
                    if (bVar == null) {
                        z3 = true;
                    } else {
                        z3 = false;
                    }
                    if (j12 != 0) {
                        if (z3) {
                            j10 |= QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
                        } else {
                            j10 |= QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
                        }
                    }
                } else {
                    z3 = false;
                }
            } else {
                i6 = 0;
            }
            j11 = j10 & 193;
            if (j11 != 0) {
                if (bVar != null) {
                    z2 = true;
                } else {
                    z2 = false;
                }
                if (j11 != 0) {
                    if (z2) {
                        j10 |= QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED;
                    } else {
                        j10 |= 4096;
                    }
                }
            } else {
                z2 = false;
            }
            j12 = j10 & 194;
            if (j12 != 0) {
                if (bVar == null) {
                    z3 = true;
                } else {
                    z3 = false;
                }
                if (j12 != 0) {
                    if (z3) {
                        j10 |= QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
                    } else {
                        j10 |= QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
                    }
                }
            } else {
                z3 = false;
            }
        } else {
            i6 = 0;
            z2 = false;
            z3 = false;
            packageName = null;
        }
        if ((j10 & QuickStepContract.SYSUI_STATE_SEARCH_DISABLED) == 0) {
            duration = null;
        } else {
            MutableLiveData mutableLiveData2 = bVar != null ? bVar.f9710f : null;
            updateLiveDataRegistration(1, mutableLiveData2);
            if (mutableLiveData2 != null) {
                duration = (Duration) mutableLiveData2.getValue();
            } else {
                duration = null;
            }
        }
        if ((QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED & j10) != 0) {
            h0 h0Var = bVar != null ? bVar.f9707c : null;
            MutableLiveData mutableLiveData3 = h0Var != null ? (MutableLiveData) h0Var.f24860a : null;
            updateLiveDataRegistration(0, mutableLiveData3);
            zSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData3 != null ? (Boolean) mutableLiveData3.getValue() : null);
        } else {
            zSafeUnbox = false;
        }
        if ((j10 & 194) == 0) {
            duration = null;
        } else if (z3) {
            duration = Duration.ZERO;
        }
        long j13 = j10 & 193;
        if (j13 != 0) {
            if (!z2) {
                zSafeUnbox = false;
            }
            if (j13 != 0) {
                j10 |= zSafeUnbox ? 512L : 256L;
            }
            if (!zSafeUnbox) {
                i10 = 8;
            }
        }
        if ((j10 & 194) != 0) {
            this.f8784e.c(duration);
        }
        if ((192 & j10) != 0) {
            this.f8784e.d(packageName);
            this.f8784e.f(Integer.valueOf(i6));
            if (this.f8786i.isInflated()) {
                this.f8786i.getBinding().setVariable(56, bVar);
            }
        }
        if ((160 & j10) != 0) {
            this.f8784e.e(taskListViewModel);
            if (this.f8786i.isInflated()) {
                this.f8786i.getBinding().setVariable(57, taskListViewModel);
            }
        }
        if ((164 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f8785h.setScaleX(fSafeUnbox);
            this.f8785h.setScaleY(fSafeUnbox);
        }
        if ((j10 & 193) != 0 && !this.f8786i.isInflated()) {
            this.f8786i.getViewStub().setVisibility(i10);
        }
        if ((j10 & 144) != 0) {
            this.f8788k.setViewModel(taskViewModel);
        }
        ViewDataBinding.executeBindingsOn(this.f8784e);
        if (this.f8786i.getBinding() != null) {
            ViewDataBinding.executeBindingsOn(this.f8786i.getBinding());
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            if (this.f8794p != 0) {
                return true;
            }
            return this.f8784e.hasPendingBindings();
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8794p = 128L;
        }
        this.f8784e.invalidateAll();
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 == 0) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f8794p |= 1;
            }
            return true;
        }
        if (i6 == 1) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f8794p |= 2;
            }
            return true;
        }
        if (i6 == 2) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f8794p |= 4;
            }
            return true;
        }
        if (i6 != 3) {
            return false;
        }
        if (i10 != 0) {
            return false;
        }
        synchronized (this) {
            this.f8794p |= 8;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void setLifecycleOwner(LifecycleOwner lifecycleOwner) {
        super.setLifecycleOwner(lifecycleOwner);
        this.f8784e.setLifecycleOwner(lifecycleOwner);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (60 == i6) {
            e((TaskViewModel) obj);
        } else if (57 == i6) {
            d((TaskListViewModel) obj);
        } else {
            if (56 != i6) {
                return false;
            }
            c((ee.b) obj);
        }
        return true;
    }
}

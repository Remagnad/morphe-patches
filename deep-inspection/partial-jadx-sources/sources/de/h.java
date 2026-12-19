package de;

import android.content.ComponentName;
import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewStub;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewStubProxy;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.ui.common.taskScene.SlimTaskSceneView;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import com.sec.android.app.launcher.R;
import java.time.Duration;
import java.util.List;
import w8.h0;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends g {

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final ViewDataBinding.IncludedLayouts f8780r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final SparseIntArray f8781s;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public long f8782q;

    static {
        ViewDataBinding.IncludedLayouts includedLayouts = new ViewDataBinding.IncludedLayouts(7);
        f8780r = includedLayouts;
        includedLayouts.setIncludes(0, new String[]{"digital_well_being_layout"}, new int[]{5}, new int[]{R.layout.digital_well_being_layout});
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8781s = sparseIntArray;
        sparseIntArray.put(R.id.icon, 4);
        sparseIntArray.put(R.id.task_lock_stub, 3);
        sparseIntArray.put(R.id.task_scene, 6);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public h(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 7, f8780r, f8781s);
        super(dataBindingComponent, view, (c) objArrMapBindings[5], (View) objArrMapBindings[4], (TextView) objArrMapBindings[2], new ViewStubProxy((ViewStub) objArrMapBindings[3]), (SlimTaskSceneView) objArrMapBindings[6], (TaskView) objArrMapBindings[0]);
        this.f8782q = -1L;
        setContainedBinding(this.f8771e);
        this.f8773i.setTag(null);
        ((LinearLayout) objArrMapBindings[1]).setTag(null);
        this.f8774j.setContainingBinding(this);
        this.f8776l.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // de.g
    public final void c(ee.b bVar) {
        this.f8779o = bVar;
        synchronized (this) {
            this.f8782q |= 128;
        }
        notifyPropertyChanged(56);
        super.requestRebind();
    }

    @Override // de.g
    public final void d(TaskListViewModel taskListViewModel) {
        this.f8778n = taskListViewModel;
        synchronized (this) {
            this.f8782q |= 64;
        }
        notifyPropertyChanged(57);
        super.requestRebind();
    }

    @Override // de.g
    public final void e(TaskViewModel taskViewModel) {
        this.f8777m = taskViewModel;
        synchronized (this) {
            this.f8782q |= 32;
        }
        notifyPropertyChanged(60);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:52:0x00a7 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:53:0x00a9  */
    /* JADX WARN: Code duplicated, block: B:54:0x00ac  */
    /* JADX WARN: Code duplicated, block: B:56:0x00b0 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:57:0x00b2  */
    /* JADX WARN: Code duplicated, block: B:58:0x00b5  */
    /* JADX WARN: Code duplicated, block: B:59:0x00ba  */
    /* JADX WARN: Code duplicated, block: B:62:0x00c2 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:63:0x00c4  */
    /* JADX WARN: Code duplicated, block: B:64:0x00c7  */
    /* JADX WARN: Code duplicated, block: B:66:0x00cb A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:67:0x00cd  */
    /* JADX WARN: Code duplicated, block: B:68:0x00d2  */
    /* JADX WARN: Code duplicated, block: B:69:0x00d5  */
    /* JADX WARN: Code duplicated, block: B:79:0x00f6  */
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
        Duration duration2;
        long j11;
        long j12;
        ComponentName topComponent;
        Task.TaskKey key;
        synchronized (this) {
            j10 = this.f8782q;
            this.f8782q = 0L;
        }
        TaskViewModel taskViewModel = this.f8777m;
        TaskListViewModel taskListViewModel = this.f8778n;
        ee.b bVar = this.f8779o;
        float fSafeUnbox2 = 0.0f;
        if ((340 & j10) != 0) {
            if ((j10 & 324) != 0) {
                MutableLiveData mutableLiveData = taskListViewModel != null ? taskListViewModel.A : null;
                updateLiveDataRegistration(2, mutableLiveData);
                fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Float) mutableLiveData.getValue() : null);
            } else {
                fSafeUnbox = 0.0f;
            }
            if ((j10 & 336) != 0) {
                MutableLiveData mutableLiveData2 = taskListViewModel != null ? taskListViewModel.f7352y : null;
                updateLiveDataRegistration(4, mutableLiveData2);
                fSafeUnbox2 = ViewDataBinding.safeUnbox(mutableLiveData2 != null ? (Float) mutableLiveData2.getValue() : null);
            }
        } else {
            fSafeUnbox = 0.0f;
        }
        int i10 = 0;
        if ((387 & j10) != 0) {
            if ((j10 & 384) != 0) {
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
                j11 = j10 & 385;
                if (j11 != 0) {
                    if (bVar != null) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                    if (j11 != 0) {
                        if (z2) {
                            j10 |= QuickStepContract.SYSUI_STATE_BUBBLES_EXPANDED;
                        } else {
                            j10 |= QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED;
                        }
                    }
                } else {
                    z2 = false;
                }
                j12 = j10 & 386;
                if (j12 != 0) {
                    if (bVar == null) {
                        z3 = true;
                    } else {
                        z3 = false;
                    }
                    if (j12 != 0) {
                        if (z3) {
                            j10 |= 4096;
                        } else {
                            j10 |= QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
                        }
                    }
                } else {
                    z3 = false;
                }
            } else {
                i6 = 0;
            }
            j11 = j10 & 385;
            if (j11 != 0) {
                if (bVar != null) {
                    z2 = true;
                } else {
                    z2 = false;
                }
                if (j11 != 0) {
                    if (z2) {
                        j10 |= QuickStepContract.SYSUI_STATE_BUBBLES_EXPANDED;
                    } else {
                        j10 |= QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED;
                    }
                }
            } else {
                z2 = false;
            }
            j12 = j10 & 386;
            if (j12 != 0) {
                if (bVar == null) {
                    z3 = true;
                } else {
                    z3 = false;
                }
                if (j12 != 0) {
                    if (z3) {
                        j10 |= 4096;
                    } else {
                        j10 |= QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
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
        if ((j10 & QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED) == 0) {
            duration = null;
        } else {
            MutableLiveData mutableLiveData3 = bVar != null ? bVar.f9710f : null;
            updateLiveDataRegistration(1, mutableLiveData3);
            if (mutableLiveData3 != null) {
                duration = (Duration) mutableLiveData3.getValue();
            } else {
                duration = null;
            }
        }
        if ((j10 & QuickStepContract.SYSUI_STATE_BUBBLES_EXPANDED) != 0) {
            h0 h0Var = bVar != null ? bVar.f9707c : null;
            MutableLiveData mutableLiveData4 = h0Var != null ? (MutableLiveData) h0Var.f24860a : null;
            updateLiveDataRegistration(0, mutableLiveData4);
            zSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData4 != null ? (Boolean) mutableLiveData4.getValue() : null);
        } else {
            zSafeUnbox = false;
        }
        if ((j10 & 386) != 0) {
            if (z3) {
                duration = Duration.ZERO;
            }
            duration2 = duration;
        } else {
            duration2 = null;
        }
        long j13 = j10 & 385;
        if (j13 != 0) {
            if (!z2) {
                zSafeUnbox = false;
            }
            if (j13 != 0) {
                j10 |= zSafeUnbox ? QuickStepContract.SYSUI_STATE_SEARCH_DISABLED : 512L;
            }
            if (!zSafeUnbox) {
                i10 = 8;
            }
        }
        if ((j10 & 386) != 0) {
            this.f8771e.c(duration2);
        }
        if ((j10 & 384) != 0) {
            this.f8771e.d(packageName);
            this.f8771e.f(Integer.valueOf(i6));
            if (this.f8774j.isInflated()) {
                this.f8774j.getBinding().setVariable(56, bVar);
            }
        }
        if ((336 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f8772h.setAlpha(fSafeUnbox2);
            this.f8773i.setAlpha(fSafeUnbox2);
        }
        if ((324 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f8772h.setScaleX(fSafeUnbox);
            this.f8772h.setScaleY(fSafeUnbox);
            this.f8773i.setScaleX(fSafeUnbox);
            this.f8773i.setScaleY(fSafeUnbox);
        }
        if ((j10 & 385) != 0 && !this.f8774j.isInflated()) {
            this.f8774j.getViewStub().setVisibility(i10);
        }
        if ((320 & j10) != 0 && this.f8774j.isInflated()) {
            this.f8774j.getBinding().setVariable(57, taskListViewModel);
        }
        if ((j10 & 288) != 0) {
            this.f8776l.setViewModel(taskViewModel);
        }
        ViewDataBinding.executeBindingsOn(this.f8771e);
        if (this.f8774j.getBinding() != null) {
            ViewDataBinding.executeBindingsOn(this.f8774j.getBinding());
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            if (this.f8782q != 0) {
                return true;
            }
            return this.f8771e.hasPendingBindings();
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8782q = 256L;
        }
        this.f8771e.invalidateAll();
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 == 0) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f8782q |= 1;
            }
            return true;
        }
        if (i6 == 1) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f8782q |= 2;
            }
            return true;
        }
        if (i6 == 2) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f8782q |= 4;
            }
            return true;
        }
        if (i6 == 3) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f8782q |= 8;
            }
            return true;
        }
        if (i6 != 4) {
            return false;
        }
        if (i10 != 0) {
            return false;
        }
        synchronized (this) {
            this.f8782q |= 16;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void setLifecycleOwner(LifecycleOwner lifecycleOwner) {
        super.setLifecycleOwner(lifecycleOwner);
        this.f8771e.setLifecycleOwner(lifecycleOwner);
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

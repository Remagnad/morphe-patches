package de;

import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MediatorLiveData;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskListContainerView;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.sec.android.app.launcher.R;
import ue.c0;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends k {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final ViewDataBinding.IncludedLayouts f8799l;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f8800k;

    static {
        ViewDataBinding.IncludedLayouts includedLayouts = new ViewDataBinding.IncludedLayouts(3);
        f8799l = includedLayouts;
        includedLayouts.setIncludes(0, new String[]{"clear_all_layout", "empty_message_layout"}, new int[]{1, 2}, new int[]{R.layout.clear_all_layout, R.layout.empty_message_layout});
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public l(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 3, f8799l, (SparseIntArray) null);
        super(dataBindingComponent, view, (a) objArrMapBindings[1], (e) objArrMapBindings[2], (TaskListContainerView) objArrMapBindings[0]);
        this.f8800k = -1L;
        setContainedBinding(this.f8795e);
        setContainedBinding(this.f8796h);
        this.f8797i.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // de.k
    public final void c(TaskListViewModel taskListViewModel) {
        this.f8798j = taskListViewModel;
        synchronized (this) {
            this.f8800k |= 512;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:16:0x003d  */
    /* JADX WARN: Code duplicated, block: B:25:0x0059  */
    /* JADX WARN: Code duplicated, block: B:44:0x0097  */
    /* JADX WARN: Code duplicated, block: B:53:0x00b3  */
    /* JADX WARN: Code duplicated, block: B:65:0x00dc  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        Boolean bool;
        Boolean bool2;
        Float f10;
        Boolean bool3;
        c0 c0Var;
        Integer num;
        Integer num2;
        synchronized (this) {
            j10 = this.f8800k;
            this.f8800k = 0L;
        }
        TaskListViewModel taskListViewModel = this.f8798j;
        Boolean bool4 = null;
        float fSafeUnbox = 0.0f;
        if ((1967 & j10) != 0) {
            if ((j10 & 1537) == 0) {
                bool2 = null;
            } else {
                MutableLiveData mutableLiveData = taskListViewModel != null ? taskListViewModel.M : null;
                updateLiveDataRegistration(0, mutableLiveData);
                if (mutableLiveData != null) {
                    bool2 = (Boolean) mutableLiveData.getValue();
                } else {
                    bool2 = null;
                }
            }
            if ((j10 & 1538) == 0) {
                f10 = null;
            } else {
                MutableLiveData mutableLiveData2 = taskListViewModel != null ? taskListViewModel.f7346u0 : null;
                updateLiveDataRegistration(1, mutableLiveData2);
                if (mutableLiveData2 != null) {
                    f10 = (Float) mutableLiveData2.getValue();
                } else {
                    f10 = null;
                }
            }
            if ((j10 & 1540) != 0) {
                MutableLiveData mutableLiveData3 = taskListViewModel != null ? taskListViewModel.f7345u : null;
                updateLiveDataRegistration(2, mutableLiveData3);
                fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData3 != null ? (Float) mutableLiveData3.getValue() : null);
            }
            if ((j10 & 1544) == 0) {
                bool3 = null;
            } else {
                MutableLiveData mutableLiveData4 = taskListViewModel != null ? taskListViewModel.H : null;
                updateLiveDataRegistration(3, mutableLiveData4);
                if (mutableLiveData4 != null) {
                    bool3 = (Boolean) mutableLiveData4.getValue();
                } else {
                    bool3 = null;
                }
            }
            if ((j10 & 1568) == 0) {
                c0Var = null;
            } else {
                MediatorLiveData mediatorLiveData = taskListViewModel != null ? taskListViewModel.X : null;
                updateLiveDataRegistration(5, mediatorLiveData);
                if (mediatorLiveData != null) {
                    c0Var = (c0) mediatorLiveData.getValue();
                } else {
                    c0Var = null;
                }
            }
            if ((j10 & 1664) == 0) {
                num = null;
                num2 = null;
            } else {
                MutableLiveData mutableLiveData5 = taskListViewModel != null ? taskListViewModel.J : null;
                updateLiveDataRegistration(7, mutableLiveData5);
                mm.f fVar = mutableLiveData5 != null ? (mm.f) mutableLiveData5.getValue() : null;
                if (fVar != null) {
                    num2 = (Integer) fVar.f17966e;
                    num = (Integer) fVar.f17967h;
                } else {
                    num = null;
                    num2 = null;
                }
            }
            if ((j10 & 1792) != 0) {
                MutableLiveData mutableLiveData6 = taskListViewModel != null ? taskListViewModel.Q : null;
                updateLiveDataRegistration(8, mutableLiveData6);
                if (mutableLiveData6 != null) {
                    bool4 = (Boolean) mutableLiveData6.getValue();
                }
            }
            bool = bool4;
        } else {
            bool = null;
            bool2 = null;
            f10 = null;
            bool3 = null;
            c0Var = null;
            num = null;
            num2 = null;
        }
        float f11 = fSafeUnbox;
        if ((j10 & 1540) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f8795e.getRoot().setAlpha(f11);
        }
        if ((j10 & 1544) != 0) {
            this.f8795e.e(bool3);
        }
        if ((1792 & j10) != 0) {
            this.f8795e.d(bool);
        }
        if ((1664 & j10) != 0) {
            this.f8795e.f(num);
            this.f8795e.g(num2);
        }
        if ((1568 & j10) != 0) {
            this.f8795e.c(c0Var);
        }
        if ((j10 & 1537) != 0) {
            this.f8796h.c(bool2);
        }
        if ((j10 & 1538) != 0) {
            this.f8796h.d(f10);
        }
        ViewDataBinding.executeBindingsOn(this.f8795e);
        ViewDataBinding.executeBindingsOn(this.f8796h);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            if (this.f8800k != 0) {
                return true;
            }
            return this.f8795e.hasPendingBindings() || this.f8796h.hasPendingBindings();
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8800k = QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
        }
        this.f8795e.invalidateAll();
        this.f8796h.invalidateAll();
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        switch (i6) {
            case 0:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f8800k |= 1;
                    break;
                }
                return true;
            case 1:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f8800k |= 2;
                    break;
                }
                return true;
            case 2:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f8800k |= 4;
                    break;
                }
                return true;
            case 3:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f8800k |= 8;
                    break;
                }
                return true;
            case 4:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f8800k |= 16;
                    break;
                }
                return true;
            case 5:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f8800k |= 32;
                    break;
                }
                return true;
            case 6:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f8800k |= 64;
                    break;
                }
                return true;
            case 7:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f8800k |= 128;
                    break;
                }
                return true;
            case 8:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f8800k |= 256;
                    break;
                }
                return true;
            default:
                return false;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void setLifecycleOwner(LifecycleOwner lifecycleOwner) {
        super.setLifecycleOwner(lifecycleOwner);
        this.f8795e.setLifecycleOwner(lifecycleOwner);
        this.f8796h.setLifecycleOwner(lifecycleOwner);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 != i6) {
            return false;
        }
        c((TaskListViewModel) obj);
        return true;
    }
}

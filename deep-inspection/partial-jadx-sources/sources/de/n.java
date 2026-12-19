package de;

import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.system.QuickStepContract;
import com.google.android.material.floatingactionbutton.FloatingActionButton;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import w8.h0;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends m implements he.a {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final com.google.android.material.datepicker.s f8804j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f8805k;

    public n(DataBindingComponent dataBindingComponent, View view) {
        super(dataBindingComponent, view, (FloatingActionButton) ViewDataBinding.mapBindings(dataBindingComponent, view, 1, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null)[0]);
        this.f8805k = -1L;
        this.f8801e.setTag(null);
        setRootTag(view);
        this.f8804j = new com.google.android.material.datepicker.s(1, 6, this);
        invalidateAll();
    }

    /* JADX WARN: Code duplicated, block: B:108:0x0149  */
    /* JADX WARN: Code duplicated, block: B:116:0x0166  */
    /* JADX WARN: Code duplicated, block: B:56:0x00b0  */
    /* JADX WARN: Code duplicated, block: B:72:0x00df A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:73:0x00e1  */
    /* JADX WARN: Code duplicated, block: B:75:0x00e5  */
    /* JADX WARN: Code duplicated, block: B:76:0x00ea  */
    /* JADX WARN: Code duplicated, block: B:79:0x00f0  */
    /* JADX WARN: Code duplicated, block: B:80:0x00f7  */
    /* JADX WARN: Code duplicated, block: B:82:0x00fd  */
    /* JADX WARN: Code duplicated, block: B:85:0x0106 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:87:0x0109  */
    /* JADX WARN: Code duplicated, block: B:89:0x010c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:90:0x010e  */
    /* JADX WARN: Code duplicated, block: B:91:0x0111  */
    /* JADX WARN: Code duplicated, block: B:95:0x0118  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        float f10;
        boolean z2;
        int iSafeUnbox;
        h0 h0Var;
        String str;
        boolean zSafeUnbox;
        long j11;
        long j12;
        MutableLiveData mutableLiveData;
        Boolean bool;
        float fSafeUnbox;
        synchronized (this) {
            j10 = this.f8805k;
            this.f8805k = 0L;
        }
        TaskListViewModel taskListViewModel = this.f8803i;
        ee.b bVar = this.f8802h;
        float fSafeUnbox2 = 0.0f;
        if ((184 & j10) != 0) {
            if ((j10 & 168) != 0) {
                MutableLiveData mutableLiveData2 = taskListViewModel != null ? taskListViewModel.A : null;
                updateLiveDataRegistration(3, mutableLiveData2);
                fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData2 != null ? (Float) mutableLiveData2.getValue() : null);
            } else {
                fSafeUnbox = 0.0f;
            }
            if ((j10 & 176) != 0) {
                MutableLiveData mutableLiveData3 = taskListViewModel != null ? taskListViewModel.f7352y : null;
                updateLiveDataRegistration(4, mutableLiveData3);
                fSafeUnbox2 = ViewDataBinding.safeUnbox(mutableLiveData3 != null ? (Float) mutableLiveData3.getValue() : null);
            }
            f10 = fSafeUnbox2;
            fSafeUnbox2 = fSafeUnbox;
        } else {
            f10 = 0.0f;
        }
        int i6 = 0;
        if ((199 & j10) != 0) {
            long j13 = j10 & 193;
            if (j13 != 0) {
                z2 = bVar != null;
                if (j13 != 0) {
                    j10 = z2 ? j10 | QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED : j10 | QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
                }
            } else {
                z2 = false;
            }
            if ((j10 & 198) != 0) {
                h0Var = bVar != null ? bVar.f9707c : null;
                if ((j10 & 194) == 0) {
                    str = null;
                } else {
                    MutableLiveData mutableLiveData4 = h0Var != null ? (MutableLiveData) h0Var.f24863d : null;
                    updateLiveDataRegistration(1, mutableLiveData4);
                    if (mutableLiveData4 != null) {
                        str = (String) mutableLiveData4.getValue();
                    } else {
                        str = null;
                    }
                }
                if ((j10 & 196) != 0) {
                    MutableLiveData mutableLiveData5 = h0Var != null ? (MutableLiveData) h0Var.f24861b : null;
                    updateLiveDataRegistration(2, mutableLiveData5);
                    iSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData5 != null ? (Integer) mutableLiveData5.getValue() : null);
                } else {
                    iSafeUnbox = 0;
                }
            }
            if ((j10 & QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED) != 0) {
                if (bVar != null) {
                    h0Var = bVar.f9707c;
                }
                if (h0Var != null) {
                    mutableLiveData = (MutableLiveData) h0Var.f24860a;
                } else {
                    mutableLiveData = null;
                }
                updateLiveDataRegistration(0, mutableLiveData);
                if (mutableLiveData != null) {
                    bool = (Boolean) mutableLiveData.getValue();
                } else {
                    bool = null;
                }
                zSafeUnbox = ViewDataBinding.safeUnbox(bool);
            } else {
                zSafeUnbox = false;
            }
            j11 = j10 & 193;
            if (j11 != 0) {
                if (!z2) {
                    zSafeUnbox = false;
                }
                if (j11 != 0) {
                    if (zSafeUnbox) {
                        j12 = 512;
                    } else {
                        j12 = 256;
                    }
                    j10 |= j12;
                }
                if (!zSafeUnbox) {
                    i6 = 8;
                }
            }
            if ((176 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f8801e.setAlpha(f10);
            }
            if ((168 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f8801e.setScaleX(fSafeUnbox2);
                this.f8801e.setScaleY(fSafeUnbox2);
            }
            if ((j10 & 193) != 0) {
                this.f8801e.setVisibility(i6);
            }
            if ((j10 & 196) != 0 && ViewDataBinding.getBuildSdkInt() >= 8) {
                this.f8801e.setColorFilter(iSafeUnbox);
            }
            if ((128 & j10) != 0) {
                this.f8801e.setOnClickListener(this.f8804j);
            }
            if ((j10 & 194) != 0 || ViewDataBinding.getBuildSdkInt() < 4) {
            }
            this.f8801e.setContentDescription(str);
            return;
        }
        z2 = false;
        iSafeUnbox = 0;
        h0Var = null;
        str = null;
        if ((j10 & QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED) != 0) {
            if (bVar != null) {
                h0Var = bVar.f9707c;
            }
            if (h0Var != null) {
                mutableLiveData = (MutableLiveData) h0Var.f24860a;
            } else {
                mutableLiveData = null;
            }
            updateLiveDataRegistration(0, mutableLiveData);
            if (mutableLiveData != null) {
                bool = (Boolean) mutableLiveData.getValue();
            } else {
                bool = null;
            }
            zSafeUnbox = ViewDataBinding.safeUnbox(bool);
        } else {
            zSafeUnbox = false;
        }
        j11 = j10 & 193;
        if (j11 != 0) {
            if (!z2) {
                zSafeUnbox = false;
            }
            if (j11 != 0) {
                if (zSafeUnbox) {
                    j12 = 512;
                } else {
                    j12 = 256;
                }
                j10 |= j12;
            }
            if (!zSafeUnbox) {
                i6 = 8;
            }
        }
        if ((176 & j10) != 0) {
            this.f8801e.setAlpha(f10);
        }
        if ((168 & j10) != 0) {
            this.f8801e.setScaleX(fSafeUnbox2);
            this.f8801e.setScaleY(fSafeUnbox2);
        }
        if ((j10 & 193) != 0) {
            this.f8801e.setVisibility(i6);
        }
        if ((j10 & 196) != 0) {
            this.f8801e.setColorFilter(iSafeUnbox);
        }
        if ((128 & j10) != 0) {
            this.f8801e.setOnClickListener(this.f8804j);
        }
        if ((j10 & 194) != 0) {
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8805k != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8805k = 128L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 == 0) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f8805k |= 1;
            }
            return true;
        }
        if (i6 == 1) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f8805k |= 2;
            }
            return true;
        }
        if (i6 == 2) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f8805k |= 4;
            }
            return true;
        }
        if (i6 == 3) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f8805k |= 8;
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
            this.f8805k |= 16;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (57 == i6) {
            this.f8803i = (TaskListViewModel) obj;
            synchronized (this) {
                this.f8805k |= 32;
            }
            notifyPropertyChanged(57);
            super.requestRebind();
        } else {
            if (56 != i6) {
                return false;
            }
            this.f8802h = (ee.b) obj;
            synchronized (this) {
                this.f8805k |= 64;
            }
            notifyPropertyChanged(56);
            super.requestRebind();
        }
        return true;
    }
}

package ef;

import android.util.SparseIntArray;
import android.view.View;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.TextViewBindingAdapter;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.ui.common.BindingAdapters;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListHeaderLabelContainer;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class x extends w {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f9828l;

    /* JADX WARN: Illegal instructions before constructor call */
    public x(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 3, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        super(dataBindingComponent, view, (AppCompatTextView) objArrMapBindings[1], (ListHeaderLabelContainer) objArrMapBindings[0], (AppCompatTextView) objArrMapBindings[2]);
        this.f9828l = -1L;
        this.f9823e.setTag(null);
        this.f9824h.setTag(null);
        this.f9825i.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // ef.w
    public final void c(WidgetListData widgetListData) {
        this.f9826j = widgetListData;
        synchronized (this) {
            this.f9828l |= 1;
        }
        notifyPropertyChanged(17);
        super.requestRebind();
    }

    @Override // ef.w
    public final void d(WidgetListViewModel widgetListViewModel) {
        this.f9827k = widgetListViewModel;
        synchronized (this) {
            this.f9828l |= 2;
        }
        notifyPropertyChanged(41);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:49:0x00a0  */
    /* JADX WARN: Code duplicated, block: B:52:0x00a7 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:53:0x00a9  */
    /* JADX WARN: Code duplicated, block: B:54:0x00ab  */
    /* JADX WARN: Code duplicated, block: B:56:0x00ae A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:57:0x00b0  */
    /* JADX WARN: Code duplicated, block: B:58:0x00b3  */
    /* JADX WARN: Code duplicated, block: B:62:0x00b9  */
    /* JADX WARN: Code duplicated, block: B:63:0x00bc A[PHI: r2
      0x00bc: PHI (r2v4 long) = (r2v3 long), (r2v7 long) binds: [B:51:0x00a5, B:60:0x00b6] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:66:0x00c2  */
    /* JADX WARN: Code duplicated, block: B:69:0x00d2  */
    /* JADX WARN: Code duplicated, block: B:76:? A[RETURN, SYNTHETIC] */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int type;
        boolean z2;
        CharSequence label;
        int colorFromResource;
        int colorFromResource2;
        int i6;
        int i10;
        boolean z3;
        long j11;
        int i11;
        boolean z9;
        long j12;
        ff.d dVar;
        boolean zD;
        long j13;
        long j14;
        synchronized (this) {
            j10 = this.f9828l;
            this.f9828l = 0L;
        }
        WidgetListData widgetListData = this.f9826j;
        WidgetListViewModel widgetListViewModel = this.f9827k;
        long j15 = j10 & 5;
        if (j15 != 0) {
            if (widgetListData != null) {
                label = widgetListData.getLabel();
                type = widgetListData.getType();
            } else {
                type = 0;
                label = null;
            }
            z2 = type == 2;
            if (j15 != 0) {
                j10 = z2 ? j10 | QuickStepContract.SYSUI_STATE_SEARCH_DISABLED : j10 | 512;
            }
        } else {
            type = 0;
            z2 = false;
            label = null;
        }
        long j16 = j10 & 6;
        if (j16 != 0) {
            if (widgetListViewModel != null) {
                zD = widgetListViewModel.d();
                dVar = widgetListViewModel.F;
            } else {
                dVar = null;
                zD = false;
            }
            if (j16 != 0) {
                if (zD) {
                    j13 = j10 | 64;
                    j14 = 256;
                } else {
                    j13 = j10 | 32;
                    j14 = 128;
                }
                j10 = j13 | j14;
            }
            AppCompatTextView appCompatTextView = this.f9825i;
            colorFromResource = zD ? ViewDataBinding.getColorFromResource(appCompatTextView, R.color.list_header_label_sub_color) : ViewDataBinding.getColorFromResource(appCompatTextView, R.color.list_theme_color);
            colorFromResource2 = zD ? ViewDataBinding.getColorFromResource(this.f9823e, R.color.list_header_label_color) : ViewDataBinding.getColorFromResource(this.f9823e, R.color.list_theme_color);
            ff.a aVar = dVar != null ? dVar.f11223i : null;
            if (aVar != null) {
                i10 = aVar.D;
                i6 = aVar.f11194k;
            }
            if ((512 & j10) == 0 && type == 3) {
                z3 = true;
            } else {
                z3 = false;
            }
            j11 = j10 & 5;
            if (j11 == 0) {
                i11 = 0;
            } else {
                if (z2) {
                    z9 = true;
                } else {
                    z9 = z3;
                }
                if (j11 != 0) {
                    if (z9) {
                        j12 = 16;
                    } else {
                        j12 = 8;
                    }
                    j10 |= j12;
                }
                if (z9) {
                    i11 = 0;
                } else {
                    i11 = 8;
                }
            }
            if ((5 & j10) != 0) {
                TextViewBindingAdapter.setText(this.f9823e, label);
                this.f9825i.setVisibility(i11);
            }
            if ((j10 & 6) != 0) {
                zn.a.Z(colorFromResource2, this.f9823e);
                BindingAdapters.setLayoutWidth(this.f9824h, i10);
                zn.a.e0(this.f9824h, i6);
                zn.a.Z(colorFromResource, this.f9825i);
            }
        }
        colorFromResource = 0;
        colorFromResource2 = 0;
        i6 = 0;
        i10 = 0;
        if ((512 & j10) == 0) {
            z3 = false;
        } else {
            z3 = false;
        }
        j11 = j10 & 5;
        if (j11 == 0) {
            i11 = 0;
        } else {
            if (z2) {
                z9 = true;
            } else {
                z9 = z3;
            }
            if (j11 != 0) {
                if (z9) {
                    j12 = 16;
                } else {
                    j12 = 8;
                }
                j10 |= j12;
            }
            if (z9) {
                i11 = 0;
            } else {
                i11 = 8;
            }
        }
        if ((5 & j10) != 0) {
            TextViewBindingAdapter.setText(this.f9823e, label);
            this.f9825i.setVisibility(i11);
        }
        if ((j10 & 6) != 0) {
            zn.a.Z(colorFromResource2, this.f9823e);
            BindingAdapters.setLayoutWidth(this.f9824h, i10);
            zn.a.e0(this.f9824h, i6);
            zn.a.Z(colorFromResource, this.f9825i);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f9828l != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f9828l = 4L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (17 == i6) {
            c((WidgetListData) obj);
        } else {
            if (41 != i6) {
                return false;
            }
            d((WidgetListViewModel) obj);
        }
        return true;
    }
}

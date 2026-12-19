package d9;

import android.text.TextUtils;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.TextViewBindingAdapter;
import com.honeyspace.search.ui.honeypot.presentation.content.ContrastTextView;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class b0 extends a0 {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final SparseIntArray f8403n;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f8404m;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8403n = sparseIntArray;
        sparseIntArray.put(R.id.info_layout, 5);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public b0(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 6, (ViewDataBinding.IncludedLayouts) null, f8403n);
        super(dataBindingComponent, view, (ContrastTextView) objArrMapBindings[3], (ContrastTextView) objArrMapBindings[1], (ContrastTextView) objArrMapBindings[2], (ContrastTextView) objArrMapBindings[4]);
        this.f8404m = -1L;
        ((FrameLayout) objArrMapBindings[0]).setTag(null);
        this.f8394e.setTag(null);
        this.f8395h.setTag(null);
        this.f8396i.setTag(null);
        this.f8397j.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // d9.a0
    public final void c(u9.c cVar) {
        this.f8398k = cVar;
        synchronized (this) {
            this.f8404m |= 1;
        }
        notifyPropertyChanged(39);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        String str;
        String str2;
        String str3;
        int i6;
        int i10;
        int i11;
        synchronized (this) {
            j10 = this.f8404m;
            this.f8404m = 0L;
        }
        u9.c cVar = this.f8398k;
        long j11 = j10 & 3;
        String str4 = null;
        int i12 = 0;
        if (j11 != 0) {
            if (cVar != null) {
                str4 = cVar.f23710d;
                str2 = cVar.f23713g;
                str3 = cVar.f23712f;
                str = cVar.f23711e;
            } else {
                str = null;
                str2 = null;
                str3 = null;
            }
            boolean zIsEmpty = TextUtils.isEmpty(str4);
            boolean zIsEmpty2 = TextUtils.isEmpty(str2);
            boolean zIsEmpty3 = TextUtils.isEmpty(str3);
            boolean zIsEmpty4 = TextUtils.isEmpty(str);
            if (j11 != 0) {
                j10 |= zIsEmpty ? 32L : 16L;
            }
            if ((j10 & 3) != 0) {
                j10 |= zIsEmpty2 ? 128L : 64L;
            }
            if ((j10 & 3) != 0) {
                j10 |= zIsEmpty3 ? 512L : 256L;
            }
            if ((j10 & 3) != 0) {
                j10 |= zIsEmpty4 ? 8L : 4L;
            }
            int i13 = zIsEmpty ? 8 : 0;
            i10 = zIsEmpty2 ? 8 : 0;
            i11 = zIsEmpty3 ? 8 : 0;
            i6 = zIsEmpty4 ? 8 : 0;
            i12 = i13;
        } else {
            str = null;
            str2 = null;
            str3 = null;
            i6 = 0;
            i10 = 0;
            i11 = 0;
        }
        if ((j10 & 3) != 0) {
            TextViewBindingAdapter.setText(this.f8394e, str4);
            this.f8394e.setVisibility(i12);
            TextViewBindingAdapter.setText(this.f8395h, str2);
            this.f8395h.setVisibility(i10);
            TextViewBindingAdapter.setText(this.f8396i, str);
            this.f8396i.setVisibility(i6);
            TextViewBindingAdapter.setText(this.f8397j, str3);
            this.f8397j.setVisibility(i11);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8404m != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8404m = 2L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (39 != i6) {
            return false;
        }
        c((u9.c) obj);
        return true;
    }
}

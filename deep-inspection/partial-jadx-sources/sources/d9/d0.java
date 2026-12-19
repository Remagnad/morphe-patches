package d9;

import android.text.TextUtils;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.TextViewBindingAdapter;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class d0 extends c0 {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final SparseIntArray f8430m;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f8431l;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8430m = sparseIntArray;
        sparseIntArray.put(R.id.overlay_image, 4);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public d0(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 5, (ViewDataBinding.IncludedLayouts) null, f8430m);
        ImageView imageView = (ImageView) objArrMapBindings[1];
        super(dataBindingComponent, view, imageView, (LinearLayout) objArrMapBindings[2], (TextView) objArrMapBindings[3]);
        this.f8431l = -1L;
        this.f8421e.setTag(null);
        ((ConstraintLayout) objArrMapBindings[0]).setTag(null);
        this.f8422h.setTag(null);
        this.f8423i.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // d9.c0
    public final void c(u9.c cVar) {
        this.f8424j = cVar;
        synchronized (this) {
            this.f8431l |= 1;
        }
        notifyPropertyChanged(39);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        String str;
        String str2;
        synchronized (this) {
            j10 = this.f8431l;
            this.f8431l = 0L;
        }
        u9.c cVar = this.f8424j;
        long j11 = j10 & 3;
        int i6 = 0;
        String str3 = null;
        if (j11 != 0) {
            if (cVar != null) {
                String str4 = cVar.f23710d;
                str3 = cVar.f23712f;
                str2 = str4;
            } else {
                str2 = null;
            }
            boolean zIsEmpty = TextUtils.isEmpty(str3);
            if (j11 != 0) {
                j10 |= zIsEmpty ? 8L : 4L;
            }
            i6 = zIsEmpty ? 8 : 0;
            String str5 = str3;
            str3 = str2;
            str = str5;
        } else {
            str = null;
        }
        if ((j10 & 3) != 0) {
            if (ViewDataBinding.getBuildSdkInt() >= 4) {
                this.f8421e.setContentDescription(str3);
            }
            this.f8422h.setVisibility(i6);
            TextViewBindingAdapter.setText(this.f8423i, str);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8431l != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8431l = 2L;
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

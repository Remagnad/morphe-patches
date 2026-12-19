package d9;

import android.graphics.Bitmap;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.TextViewBindingAdapter;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class l extends k {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final SparseIntArray f8492o;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final View f8493l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final RelativeLayout f8494m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f8495n;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8492o = sparseIntArray;
        sparseIntArray.put(R.id.header_title_group, 6);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public l(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 7, (ViewDataBinding.IncludedLayouts) null, f8492o);
        super(dataBindingComponent, view, (TextView) objArrMapBindings[3], (ImageView) objArrMapBindings[4], (TextView) objArrMapBindings[5], (LinearLayout) objArrMapBindings[6]);
        this.f8495n = -1L;
        this.f8481e.setTag(null);
        this.f8482h.setTag(null);
        this.f8483i.setTag(null);
        ((LinearLayout) objArrMapBindings[0]).setTag(null);
        View view2 = (View) objArrMapBindings[1];
        this.f8493l = view2;
        view2.setTag(null);
        RelativeLayout relativeLayout = (RelativeLayout) objArrMapBindings[2];
        this.f8494m = relativeLayout;
        relativeLayout.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // d9.k
    public final void c(t9.a aVar) {
        this.f8485k = aVar;
        synchronized (this) {
            this.f8495n |= 1;
        }
        notifyPropertyChanged(9);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        String str;
        String str2;
        int i6;
        int i10;
        int i11;
        int i12;
        String str3;
        Bitmap bitmap;
        boolean z2;
        int i13;
        long j11;
        long j12;
        synchronized (this) {
            j10 = this.f8495n;
            this.f8495n = 0L;
        }
        t9.a aVar = this.f8485k;
        long j13 = j10 & 3;
        String str4 = null;
        int i14 = 0;
        if (j13 != 0) {
            if (aVar != null) {
                z2 = aVar.f22886j != null;
                i13 = aVar.f22890n;
                str3 = aVar.f22887k;
                bitmap = aVar.f22881e;
                str2 = aVar.f22879c;
                str = aVar.f22885i;
            } else {
                str = null;
                str3 = null;
                bitmap = null;
                str2 = null;
                z2 = false;
                i13 = 0;
            }
            if (j13 != 0) {
                j10 |= z2 ? 8L : 4L;
            }
            int i15 = z2 ? 0 : 8;
            boolean z3 = bitmap == null;
            if ((j10 & 3) != 0) {
                j10 |= z3 ? 128L : 64L;
            }
            int length = str2 != null ? str2.length() : 0;
            i12 = z3 ? 8 : 0;
            boolean z9 = length > 0;
            if ((j10 & 3) != 0) {
                if (z9) {
                    j11 = j10 | 32;
                    j12 = 512;
                } else {
                    j11 = j10 | 16;
                    j12 = 256;
                }
                j10 = j11 | j12;
            }
            int i16 = z9 ? 8 : 0;
            i14 = z9 ? 0 : 8;
            i6 = i15;
            str4 = str3;
            i10 = i16;
            int i17 = i13;
            i11 = i14;
            i14 = i17;
        } else {
            str = null;
            str2 = null;
            i6 = 0;
            i10 = 0;
            i11 = 0;
            i12 = 0;
        }
        if ((j10 & 3) != 0) {
            if (ViewDataBinding.getBuildSdkInt() >= 4) {
                this.f8481e.setContentDescription(str4);
            }
            TextViewBindingAdapter.setText(this.f8481e, str);
            this.f8481e.setVisibility(i6);
            this.f8482h.setVisibility(i12);
            TextViewBindingAdapter.setText(this.f8483i, str2);
            this.f8493l.setVisibility(i10);
            xn.s.f0(this.f8493l, Integer.valueOf(i14));
            this.f8494m.setVisibility(i11);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8495n != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8495n = 2L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (9 != i6) {
            return false;
        }
        c((t9.a) obj);
        return true;
    }
}

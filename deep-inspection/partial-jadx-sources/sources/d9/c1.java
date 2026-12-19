package d9;

import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.ImageViewBindingAdapter;
import androidx.databinding.adapters.TextViewBindingAdapter;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.search.ui.honeypot.presentation.content.ContrastTextView;
import com.sec.android.app.launcher.R;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class c1 extends b1 {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final SparseIntArray f8425s;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final ImageView f8426q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public long f8427r;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8425s = sparseIntArray;
        sparseIntArray.put(R.id.icon, 8);
        sparseIntArray.put(R.id.action_button, 9);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public c1(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 10, (ViewDataBinding.IncludedLayouts) null, f8425s);
        super(dataBindingComponent, view, (RelativeLayout) objArrMapBindings[9], (ImageView) objArrMapBindings[8], (ContrastTextView) objArrMapBindings[3], (TextView) objArrMapBindings[6], (TextView) objArrMapBindings[5], (TextView) objArrMapBindings[7], (ContrastTextView) objArrMapBindings[4], (RelativeLayout) objArrMapBindings[1]);
        this.f8427r = -1L;
        this.f8408i.setTag(null);
        ((RelativeLayout) objArrMapBindings[0]).setTag(null);
        ImageView imageView = (ImageView) objArrMapBindings[2];
        this.f8426q = imageView;
        imageView.setTag(null);
        this.f8409j.setTag(null);
        this.f8410k.setTag(null);
        this.f8411l.setTag(null);
        this.f8412m.setTag(null);
        this.f8413n.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // d9.b1
    public final void c(u9.c cVar) {
        this.f8414o = cVar;
        synchronized (this) {
            this.f8427r |= 1;
        }
        notifyPropertyChanged(39);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        String str;
        Drawable drawableE;
        String str2;
        String str3;
        String str4;
        int i6;
        int i10;
        int i11;
        List list;
        String str5;
        boolean z2;
        synchronized (this) {
            j10 = this.f8427r;
            this.f8427r = 0L;
        }
        u9.c cVar = this.f8414o;
        long j11 = j10 & 3;
        String str6 = null;
        int i12 = 0;
        if (j11 != 0) {
            if (cVar != null) {
                String str7 = cVar.f23710d;
                boolean z3 = cVar.f23724r;
                String str8 = cVar.f23713g;
                str2 = cVar.f23712f;
                str3 = cVar.f23711e;
                str4 = cVar.f23714h;
                list = cVar.f23730y;
                str5 = str7;
                str6 = str8;
                z2 = z3;
            } else {
                list = null;
                str5 = null;
                str2 = null;
                str3 = null;
                str4 = null;
                z2 = false;
            }
            if (j11 != 0) {
                j10 |= z2 ? 8L : 4L;
            }
            drawableE = k9.c.E(this.f8426q.getContext(), z2 ? R.drawable.search_ic_store_open : R.drawable.search_ic_store_download);
            boolean zIsEmpty = TextUtils.isEmpty(str6);
            boolean zIsEmpty2 = TextUtils.isEmpty(str2);
            boolean zIsEmpty3 = TextUtils.isEmpty(str3);
            if ((j10 & 3) != 0) {
                j10 |= zIsEmpty ? QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED : QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
            }
            if ((j10 & 3) != 0) {
                j10 |= zIsEmpty2 ? 128L : 64L;
            }
            if ((j10 & 3) != 0) {
                j10 |= zIsEmpty3 ? 512L : 256L;
            }
            int size = list != null ? list.size() : 0;
            int i13 = zIsEmpty ? 8 : 0;
            int i14 = zIsEmpty2 ? 8 : 0;
            int i15 = zIsEmpty3 ? 8 : 0;
            boolean z9 = size == 0;
            if ((j10 & 3) != 0) {
                j10 |= z9 ? 32L : 16L;
            }
            i12 = z9 ? 8 : 0;
            str = str6;
            i11 = i12;
            str6 = str5;
            i12 = i13;
            i6 = i14;
            i10 = i15;
        } else {
            str = null;
            drawableE = null;
            str2 = null;
            str3 = null;
            str4 = null;
            i6 = 0;
            i10 = 0;
            i11 = 0;
        }
        if ((j10 & 3) != 0) {
            TextViewBindingAdapter.setText(this.f8408i, str6);
            ImageViewBindingAdapter.setImageDrawable(this.f8426q, drawableE);
            TextViewBindingAdapter.setText(this.f8409j, str);
            this.f8409j.setVisibility(i12);
            TextViewBindingAdapter.setText(this.f8410k, str2);
            this.f8410k.setVisibility(i6);
            TextViewBindingAdapter.setText(this.f8411l, str4);
            TextViewBindingAdapter.setText(this.f8412m, str3);
            this.f8412m.setVisibility(i10);
            this.f8413n.setVisibility(i11);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8427r != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8427r = 2L;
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

package d9;

import android.content.res.Resources;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.TextViewBindingAdapter;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class j extends i {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final SparseIntArray f8473l;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final View f8474j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f8475k;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8473l = sparseIntArray;
        sparseIntArray.put(R.id.footer_divider, 4);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public j(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 5, (ViewDataBinding.IncludedLayouts) null, f8473l);
        RelativeLayout relativeLayout = (RelativeLayout) objArrMapBindings[2];
        super(dataBindingComponent, view, relativeLayout, (TextView) objArrMapBindings[3]);
        this.f8475k = -1L;
        this.f8462e.setTag(null);
        this.f8463h.setTag(null);
        ((LinearLayout) objArrMapBindings[0]).setTag(null);
        View view2 = (View) objArrMapBindings[1];
        this.f8474j = view2;
        view2.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // d9.i
    public final void c(t9.a aVar) {
        this.f8464i = aVar;
        synchronized (this) {
            this.f8475k |= 1;
        }
        notifyPropertyChanged(9);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        String string;
        int i6;
        int i10;
        boolean z2;
        boolean z3;
        Resources resources;
        int i11;
        long j11;
        long j12;
        synchronized (this) {
            j10 = this.f8475k;
            this.f8475k = 0L;
        }
        t9.a aVar = this.f8464i;
        long j13 = j10 & 3;
        int i12 = 0;
        if (j13 != 0) {
            if (aVar != null) {
                i10 = aVar.f22890n;
                z3 = aVar.f22901z > aVar.f22899x;
                z2 = aVar.B;
            } else {
                z2 = false;
                i10 = 0;
                z3 = false;
            }
            if (j13 != 0) {
                if (z3) {
                    j11 = j10 | 32;
                    j12 = 128;
                } else {
                    j11 = j10 | 16;
                    j12 = 64;
                }
                j10 = j11 | j12;
            }
            if ((j10 & 3) != 0) {
                j10 |= z2 ? 8L : 4L;
            }
            int i13 = z3 ? 0 : 8;
            i12 = z3 ? 8 : 0;
            if (z2) {
                resources = this.f8463h.getResources();
                i11 = R.string.search_card_footer_action_show_fewer;
            } else {
                resources = this.f8463h.getResources();
                i11 = R.string.search_card_footer_title_show_more;
            }
            string = resources.getString(i11);
            i6 = i12;
            i12 = i13;
        } else {
            string = null;
            i6 = 0;
            i10 = 0;
        }
        if ((j10 & 3) != 0) {
            this.f8462e.setVisibility(i12);
            TextViewBindingAdapter.setText(this.f8463h, string);
            this.f8474j.setVisibility(i6);
            xn.s.f0(this.f8474j, Integer.valueOf(i10));
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8475k != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8475k = 2L;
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

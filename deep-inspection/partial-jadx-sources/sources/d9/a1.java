package d9;

import android.graphics.Insets;
import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.RelativeLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.search.ui.honeypot.presentation.control.GestureControlView;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class a1 extends z0 {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final SparseIntArray f8399n;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f8400m;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8399n = sparseIntArray;
        sparseIntArray.put(R.id.root_layout, 4);
        sparseIntArray.put(R.id.left_guideline, 5);
        sparseIntArray.put(R.id.right_guideline, 6);
        sparseIntArray.put(R.id.no_recent_searches, 7);
        sparseIntArray.put(R.id.input_layout, 8);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public a1(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 9, (ViewDataBinding.IncludedLayouts) null, f8399n);
        RelativeLayout relativeLayout = (RelativeLayout) objArrMapBindings[2];
        GestureControlView gestureControlView = (GestureControlView) objArrMapBindings[0];
        FrameLayout frameLayout = (FrameLayout) objArrMapBindings[3];
        RelativeLayout relativeLayout2 = (RelativeLayout) objArrMapBindings[1];
        super(dataBindingComponent, view, relativeLayout, gestureControlView, frameLayout, relativeLayout2);
        this.f8400m = -1L;
        this.f8615e.setTag(null);
        this.f8616h.setTag(null);
        this.f8617i.setTag(null);
        this.f8618j.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // d9.z0
    public final void c(Insets insets) {
        this.f8619k = insets;
        synchronized (this) {
            this.f8400m |= 2;
        }
        notifyPropertyChanged(33);
        super.requestRebind();
    }

    @Override // d9.z0
    public final void d(p9.d dVar) {
        this.f8620l = dVar;
        synchronized (this) {
            this.f8400m |= 1;
        }
        notifyPropertyChanged(40);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0021  */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int iA;
        int i6;
        int i10;
        int i11;
        synchronized (this) {
            j10 = this.f8400m;
            this.f8400m = 0L;
        }
        p9.d dVar = this.f8620l;
        Insets insets = this.f8619k;
        long j11 = 5 & j10;
        int i12 = 0;
        if (j11 == 0) {
            iA = 0;
        } else {
            p9.c cVar = dVar != null ? dVar.f19911d : null;
            if (cVar != null) {
                iA = cVar.a();
            } else {
                iA = 0;
            }
        }
        long j12 = j10 & 6;
        if (j12 == 0 || insets == null) {
            i6 = 0;
            i10 = 0;
            i11 = 0;
        } else {
            int i13 = insets.right;
            int i14 = insets.top;
            int i15 = insets.bottom;
            i11 = insets.left;
            i10 = i14;
            i6 = i13;
            i12 = i15;
        }
        if (j11 != 0) {
            RelativeLayout relativeLayout = this.f8615e;
            gi.k.m(relativeLayout, "view");
            relativeLayout.setPadding(iA, relativeLayout.getPaddingTop(), iA, relativeLayout.getPaddingBottom());
            FrameLayout frameLayout = this.f8617i;
            gi.k.m(frameLayout, "view");
            frameLayout.setPadding(iA, frameLayout.getPaddingTop(), iA, frameLayout.getPaddingBottom());
        }
        if (j12 != 0) {
            RelativeLayout relativeLayout2 = this.f8618j;
            gi.k.m(relativeLayout2, "view");
            ViewGroup.LayoutParams layoutParams = relativeLayout2.getLayoutParams();
            if (layoutParams == null) {
                throw new NullPointerException("null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
            }
            ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
            marginLayoutParams.bottomMargin = i12;
            relativeLayout2.setLayoutParams(marginLayoutParams);
            RelativeLayout relativeLayout3 = this.f8618j;
            gi.k.m(relativeLayout3, "view");
            ViewGroup.LayoutParams layoutParams2 = relativeLayout3.getLayoutParams();
            if (layoutParams2 == null) {
                throw new NullPointerException("null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
            }
            ViewGroup.MarginLayoutParams marginLayoutParams2 = (ViewGroup.MarginLayoutParams) layoutParams2;
            marginLayoutParams2.leftMargin = i11;
            relativeLayout3.setLayoutParams(marginLayoutParams2);
            RelativeLayout relativeLayout4 = this.f8618j;
            gi.k.m(relativeLayout4, "view");
            ViewGroup.LayoutParams layoutParams3 = relativeLayout4.getLayoutParams();
            if (layoutParams3 == null) {
                throw new NullPointerException("null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
            }
            ViewGroup.MarginLayoutParams marginLayoutParams3 = (ViewGroup.MarginLayoutParams) layoutParams3;
            marginLayoutParams3.rightMargin = i6;
            relativeLayout4.setLayoutParams(marginLayoutParams3);
            RelativeLayout relativeLayout5 = this.f8618j;
            gi.k.m(relativeLayout5, "view");
            ViewGroup.LayoutParams layoutParams4 = relativeLayout5.getLayoutParams();
            if (layoutParams4 == null) {
                throw new NullPointerException("null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
            }
            ViewGroup.MarginLayoutParams marginLayoutParams4 = (ViewGroup.MarginLayoutParams) layoutParams4;
            marginLayoutParams4.topMargin = i10;
            relativeLayout5.setLayoutParams(marginLayoutParams4);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8400m != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8400m = 4L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (40 == i6) {
            d((p9.d) obj);
        } else {
            if (33 != i6) {
                return false;
            }
            c((Insets) obj);
        }
        return true;
    }
}

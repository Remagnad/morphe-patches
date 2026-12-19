package bb;

import android.graphics.drawable.Drawable;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.ImageView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.ImageViewBindingAdapter;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderPalette;
import com.sec.android.app.launcher.R;
import hb.i0;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends k {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public long f3706p;

    /* JADX WARN: Illegal instructions before constructor call */
    public l(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 8, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        super(dataBindingComponent, view, (ImageView) objArrMapBindings[5], (ImageView) objArrMapBindings[7], (ImageView) objArrMapBindings[6], (ImageView) objArrMapBindings[4], (ImageView) objArrMapBindings[2], (OpenFolderPalette) objArrMapBindings[0], (ImageView) objArrMapBindings[1], (ImageView) objArrMapBindings[3]);
        this.f3706p = -1L;
        this.f3697e.setTag(null);
        this.f3698h.setTag(null);
        this.f3699i.setTag(null);
        this.f3700j.setTag(null);
        this.f3701k.setTag(null);
        this.f3702l.setTag(null);
        this.f3703m.setTag(null);
        this.f3704n.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    /* JADX WARN: Code duplicated, block: B:25:0x005f A[PHI: r0 r8
      0x005f: PHI (r0v2 long) = (r0v1 long), (r0v30 long) binds: [B:6:0x0012, B:23:0x0041] A[DONT_GENERATE, DONT_INLINE]
      0x005f: PHI (r8v1 android.graphics.drawable.Drawable) = (r8v0 android.graphics.drawable.Drawable), (r8v7 android.graphics.drawable.Drawable) binds: [B:6:0x0012, B:23:0x0041] A[DONT_GENERATE, DONT_INLINE]] */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int iQ;
        int iS;
        int iT;
        int iR;
        int i6;
        cb.i iVar;
        boolean z2;
        synchronized (this) {
            j10 = this.f3706p;
            this.f3706p = 0L;
        }
        i0 i0Var = this.f3705o;
        long j11 = j10 & 3;
        Drawable drawableE = null;
        int i10 = 0;
        if (j11 == 0) {
            iQ = 0;
            iS = 0;
            iT = 0;
            iR = 0;
            i6 = 0;
        } else {
            cb.h hVar = i0Var != null ? i0Var.H : null;
            if (hVar != null) {
                z2 = hVar.f4424r;
                iVar = hVar.f4426t;
            } else {
                iVar = null;
                z2 = false;
            }
            if (j11 != 0) {
                j10 |= z2 ? 8L : 4L;
            }
            drawableE = k9.c.E(this.f3698h.getContext(), z2 ? R.drawable.palette_cancel_button_popup : R.drawable.palette_cancel_button);
            if (iVar != null) {
                int iU = iVar.u();
                iS = iVar.s();
                iT = iVar.t();
                iR = iVar.r();
                int iM = iVar.m();
                iQ = iVar.q();
                i6 = iU;
                i10 = iM;
            } else {
                iQ = 0;
                iS = 0;
                iT = 0;
                iR = 0;
                i6 = 0;
            }
        }
        if ((j10 & 3) != 0) {
            zl.b.R(i10, this.f3697e);
            zl.b.S(this.f3697e, iR);
            zl.b.V(i10, this.f3697e);
            ImageViewBindingAdapter.setImageDrawable(this.f3698h, drawableE);
            zl.b.R(i10, this.f3698h);
            zl.b.S(this.f3698h, iQ);
            zl.b.V(i10, this.f3698h);
            zl.b.R(i10, this.f3699i);
            zl.b.S(this.f3699i, iR);
            zl.b.V(i10, this.f3699i);
            zl.b.R(i10, this.f3700j);
            zl.b.S(this.f3700j, iR);
            zl.b.V(i10, this.f3700j);
            zl.b.R(i10, this.f3701k);
            zl.b.S(this.f3701k, iR);
            zl.b.V(i10, this.f3701k);
            zl.b.R(i10, this.f3702l);
            zl.b.S(this.f3702l, iS);
            zl.b.T(this.f3702l, iT);
            zl.b.V(i6, this.f3702l);
            zl.b.R(i10, this.f3703m);
            zl.b.V(i10, this.f3703m);
            zl.b.R(i10, this.f3704n);
            zl.b.S(this.f3704n, iR);
            zl.b.V(i10, this.f3704n);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f3706p != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f3706p = 2L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 != i6) {
            return false;
        }
        this.f3705o = (i0) obj;
        synchronized (this) {
            this.f3706p |= 1;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
        return true;
    }
}

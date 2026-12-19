package bb;

import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.Converters;
import androidx.databinding.adapters.ViewBindingAdapter;
import com.honeyspace.ui.honeypots.folder.presentation.BlurBackground;
import com.honeyspace.ui.honeypots.folder.presentation.DialogFolderContainer;
import com.sec.android.app.launcher.R;
import hb.i0;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends a {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f3681k;

    /* JADX WARN: Illegal instructions before constructor call */
    public b(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 3, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        super(dataBindingComponent, view, (BlurBackground) objArrMapBindings[1], (DialogFolderContainer) objArrMapBindings[0], (View) objArrMapBindings[2]);
        this.f3681k = -1L;
        this.f3677e.setTag(null);
        this.f3678h.setTag(null);
        this.f3679i.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // bb.a
    public final void c(i0 i0Var) {
        this.f3680j = i0Var;
        synchronized (this) {
            this.f3681k |= 1;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v1 */
    /* JADX WARN: Type inference failed for: r4v2, types: [int] */
    /* JADX WARN: Type inference failed for: r4v6 */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        ?? r10;
        int colorFromResource;
        int i6;
        cb.h hVar;
        boolean zR0;
        boolean zK0;
        boolean zN0;
        synchronized (this) {
            j10 = this.f3681k;
            this.f3681k = 0L;
        }
        i0 i0Var = this.f3680j;
        long j11 = j10 & 3;
        int i10 = 0;
        if (j11 != 0) {
            if (i0Var != null) {
                zK0 = i0Var.K0();
                zN0 = i0Var.n0();
                hVar = i0Var.H;
                zR0 = i0Var.r0();
            } else {
                hVar = null;
                zR0 = false;
                zK0 = false;
                zN0 = false;
            }
            if (j11 != 0) {
                j10 |= zK0 ? 512L : 256L;
            }
            if ((j10 & 3) != 0) {
                j10 |= zN0 ? 32L : 16L;
            }
            if ((j10 & 3) != 0) {
                j10 |= zR0 ? 128L : 64L;
            }
            colorFromResource = ViewDataBinding.getColorFromResource(this.f3679i, zK0 ? R.color.folder_dim_background_dim_only_color : R.color.folder_dim_background_color);
            int i11 = zN0 ? (char) 0 : '\b';
            i6 = zR0 ? 0 : 8;
            boolean z2 = hVar != null ? hVar.f4424r : false;
            if ((j10 & 3) != 0) {
                j10 |= z2 ? 8L : 4L;
            }
            r10 = z2;
            i10 = i11;
        } else {
            r10 = 0;
            colorFromResource = 0;
            i6 = 0;
        }
        if ((j10 & 3) != 0) {
            this.f3677e.setVisibility(i10);
            ViewBindingAdapter.setBackground(this.f3679i, Converters.convertColorToDrawable(colorFromResource));
            this.f3679i.setVisibility(i6);
            if (ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f3678h.setAlpha((float) r10);
            }
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f3681k != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f3681k = 2L;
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
        c((i0) obj);
        return true;
    }
}

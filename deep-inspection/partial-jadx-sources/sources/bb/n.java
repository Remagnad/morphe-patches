package bb;

import android.graphics.drawable.Drawable;
import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderPreview;
import hb.i0;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends m {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public long f3710j;

    public n(DataBindingComponent dataBindingComponent, View view) {
        super(dataBindingComponent, view, (OpenFolderPreview) ViewDataBinding.mapBindings(dataBindingComponent, view, 1, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null)[0]);
        this.f3710j = -1L;
        this.f3707e.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0030  */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int iX;
        int iY;
        int iZ;
        Drawable.ConstantState constantState;
        synchronized (this) {
            j10 = this.f3710j;
            this.f3710j = 0L;
        }
        i0 i0Var = this.f3708h;
        FolderItem folderItem = this.f3709i;
        long j11 = 10 & j10;
        Drawable value = null;
        if (j11 == 0) {
            iX = 0;
            iY = 0;
            iZ = 0;
        } else {
            cb.h hVar = i0Var != null ? i0Var.H : null;
            cb.i iVar = hVar != null ? hVar.f4426t : null;
            if (iVar != null) {
                iY = iVar.y();
                iZ = iVar.z();
                iX = iVar.x();
            } else {
                iX = 0;
                iY = 0;
                iZ = 0;
            }
        }
        long j12 = j10 & 13;
        if (j12 != 0) {
            MutableLiveData<Drawable> icon = folderItem != null ? folderItem.getIcon() : null;
            updateLiveDataRegistration(0, icon);
            if (icon != null) {
                value = icon.getValue();
            }
        }
        if (j11 != 0) {
            zl.b.R(iZ, this.f3707e);
            zl.b.S(this.f3707e, iX);
            zl.b.T(this.f3707e, iY);
            zl.b.V(iZ, this.f3707e);
        }
        if (j12 != 0) {
            OpenFolderPreview openFolderPreview = this.f3707e;
            gi.k.m(openFolderPreview, "view");
            if (value == null || (constantState = value.getConstantState()) == null) {
                return;
            }
            openFolderPreview.setBackground(constantState.newDrawable().mutate());
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f3710j != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f3710j = 8L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 != 0) {
            return false;
        }
        if (i10 != 0) {
            return false;
        }
        synchronized (this) {
            this.f3710j |= 1;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 == i6) {
            this.f3708h = (i0) obj;
            synchronized (this) {
                this.f3710j |= 2;
            }
            notifyPropertyChanged(67);
            super.requestRebind();
        } else {
            if (25 != i6) {
                return false;
            }
            this.f3709i = (FolderItem) obj;
            synchronized (this) {
                this.f3710j |= 4;
            }
            notifyPropertyChanged(25);
            super.requestRebind();
        }
        return true;
    }
}

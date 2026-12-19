package com.honeyspace.ui.common.databinding;

import android.content.pm.ShortcutInfo;
import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.common.BR;
import com.honeyspace.ui.common.quickoption.DeepShortcutContainer;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class DeepShortcutContainerBindingImpl extends DeepShortcutContainerBinding {
    private static final ViewDataBinding.IncludedLayouts sIncludes = null;
    private static final SparseIntArray sViewsWithIds = null;
    private long mDirtyFlags;

    public DeepShortcutContainerBindingImpl(DataBindingComponent dataBindingComponent, View view) {
        this(dataBindingComponent, view, ViewDataBinding.mapBindings(dataBindingComponent, view, 1, sIncludes, sViewsWithIds));
    }

    @Override // androidx.databinding.ViewDataBinding
    public void executeBindings() {
        synchronized (this) {
            this.mDirtyFlags = 0L;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public boolean hasPendingBindings() {
        synchronized (this) {
            return this.mDirtyFlags != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public void invalidateAll() {
        synchronized (this) {
            this.mDirtyFlags = 2L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // com.honeyspace.ui.common.databinding.DeepShortcutContainerBinding
    public void setDeepShortcuts(List<ShortcutInfo> list) {
        this.mDeepShortcuts = list;
    }

    @Override // androidx.databinding.ViewDataBinding
    public boolean setVariable(int i6, Object obj) {
        if (BR.deepShortcuts != i6) {
            return false;
        }
        setDeepShortcuts((List) obj);
        return true;
    }

    private DeepShortcutContainerBindingImpl(DataBindingComponent dataBindingComponent, View view, Object[] objArr) {
        super(dataBindingComponent, view, 0, (DeepShortcutContainer) objArr[0]);
        this.mDirtyFlags = -1L;
        this.deepShortcutContainer.setTag(null);
        setRootTag(view);
        invalidateAll();
    }
}

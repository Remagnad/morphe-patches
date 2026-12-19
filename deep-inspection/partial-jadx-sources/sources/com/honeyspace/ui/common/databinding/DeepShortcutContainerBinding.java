package com.honeyspace.ui.common.databinding;

import android.content.pm.ShortcutInfo;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.databinding.Bindable;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.quickoption.DeepShortcutContainer;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public abstract class DeepShortcutContainerBinding extends ViewDataBinding {
    public final DeepShortcutContainer deepShortcutContainer;

    @Bindable
    protected List<ShortcutInfo> mDeepShortcuts;

    public DeepShortcutContainerBinding(Object obj, View view, int i6, DeepShortcutContainer deepShortcutContainer) {
        super(obj, view, i6);
        this.deepShortcutContainer = deepShortcutContainer;
    }

    public static DeepShortcutContainerBinding bind(View view) {
        return bind(view, DataBindingUtil.getDefaultComponent());
    }

    public static DeepShortcutContainerBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z2) {
        return inflate(layoutInflater, viewGroup, z2, DataBindingUtil.getDefaultComponent());
    }

    public List<ShortcutInfo> getDeepShortcuts() {
        return this.mDeepShortcuts;
    }

    public abstract void setDeepShortcuts(List<ShortcutInfo> list);

    @Deprecated
    public static DeepShortcutContainerBinding bind(View view, Object obj) {
        return (DeepShortcutContainerBinding) ViewDataBinding.bind(obj, view, R.layout.deep_shortcut_container);
    }

    @Deprecated
    public static DeepShortcutContainerBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z2, Object obj) {
        return (DeepShortcutContainerBinding) ViewDataBinding.inflateInternal(layoutInflater, R.layout.deep_shortcut_container, viewGroup, z2, obj);
    }

    public static DeepShortcutContainerBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, DataBindingUtil.getDefaultComponent());
    }

    @Deprecated
    public static DeepShortcutContainerBinding inflate(LayoutInflater layoutInflater, Object obj) {
        return (DeepShortcutContainerBinding) ViewDataBinding.inflateInternal(layoutInflater, R.layout.deep_shortcut_container, null, false, obj);
    }
}

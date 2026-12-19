package com.honeyspace.ui.common.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.common.R;

/* JADX INFO: loaded from: classes2.dex */
public abstract class SyncOnGuideLayoutBinding extends ViewDataBinding {
    public final FrameLayout syncOnGuide;

    public SyncOnGuideLayoutBinding(Object obj, View view, int i6, FrameLayout frameLayout) {
        super(obj, view, i6);
        this.syncOnGuide = frameLayout;
    }

    public static SyncOnGuideLayoutBinding bind(View view) {
        return bind(view, DataBindingUtil.getDefaultComponent());
    }

    public static SyncOnGuideLayoutBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z2) {
        return inflate(layoutInflater, viewGroup, z2, DataBindingUtil.getDefaultComponent());
    }

    @Deprecated
    public static SyncOnGuideLayoutBinding bind(View view, Object obj) {
        return (SyncOnGuideLayoutBinding) ViewDataBinding.bind(obj, view, R.layout.sync_on_guide_layout);
    }

    @Deprecated
    public static SyncOnGuideLayoutBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z2, Object obj) {
        return (SyncOnGuideLayoutBinding) ViewDataBinding.inflateInternal(layoutInflater, R.layout.sync_on_guide_layout, viewGroup, z2, obj);
    }

    public static SyncOnGuideLayoutBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, DataBindingUtil.getDefaultComponent());
    }

    @Deprecated
    public static SyncOnGuideLayoutBinding inflate(LayoutInflater layoutInflater, Object obj) {
        return (SyncOnGuideLayoutBinding) ViewDataBinding.inflateInternal(layoutInflater, R.layout.sync_on_guide_layout, null, false, obj);
    }
}

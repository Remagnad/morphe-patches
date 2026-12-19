package com.honeyspace.ui.common.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.databinding.Bindable;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.pageindicator.PageIndicatorView;

/* JADX INFO: loaded from: classes2.dex */
public abstract class PageIndicatorBinding extends ViewDataBinding {

    @Bindable
    protected FastRecyclerViewModel mVm;
    public final PageIndicatorView pageIndicator;

    public PageIndicatorBinding(Object obj, View view, int i6, PageIndicatorView pageIndicatorView) {
        super(obj, view, i6);
        this.pageIndicator = pageIndicatorView;
    }

    public static PageIndicatorBinding bind(View view) {
        return bind(view, DataBindingUtil.getDefaultComponent());
    }

    public static PageIndicatorBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z2) {
        return inflate(layoutInflater, viewGroup, z2, DataBindingUtil.getDefaultComponent());
    }

    public FastRecyclerViewModel getVm() {
        return this.mVm;
    }

    public abstract void setVm(FastRecyclerViewModel fastRecyclerViewModel);

    @Deprecated
    public static PageIndicatorBinding bind(View view, Object obj) {
        return (PageIndicatorBinding) ViewDataBinding.bind(obj, view, R.layout.page_indicator);
    }

    @Deprecated
    public static PageIndicatorBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z2, Object obj) {
        return (PageIndicatorBinding) ViewDataBinding.inflateInternal(layoutInflater, R.layout.page_indicator, viewGroup, z2, obj);
    }

    public static PageIndicatorBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, DataBindingUtil.getDefaultComponent());
    }

    @Deprecated
    public static PageIndicatorBinding inflate(LayoutInflater layoutInflater, Object obj) {
        return (PageIndicatorBinding) ViewDataBinding.inflateInternal(layoutInflater, R.layout.page_indicator, null, false, obj);
    }
}

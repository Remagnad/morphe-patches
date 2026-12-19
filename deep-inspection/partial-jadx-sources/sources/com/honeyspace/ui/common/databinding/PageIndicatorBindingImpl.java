package com.honeyspace.ui.common.databinding;

import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.ui.common.BR;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.common.pageindicator.PageIndicatorBindingAdapters;
import com.honeyspace.ui.common.pageindicator.PageIndicatorView;
import kotlinx.coroutines.flow.StateFlow;
import mm.f;

/* JADX INFO: loaded from: classes2.dex */
public class PageIndicatorBindingImpl extends PageIndicatorBinding {
    private static final ViewDataBinding.IncludedLayouts sIncludes = null;
    private static final SparseIntArray sViewsWithIds = null;
    private long mDirtyFlags;

    public PageIndicatorBindingImpl(DataBindingComponent dataBindingComponent, View view) {
        this(dataBindingComponent, view, ViewDataBinding.mapBindings(dataBindingComponent, view, 1, sIncludes, sViewsWithIds));
    }

    private boolean onChangeVmCurrentPage(StateFlow<Integer> stateFlow, int i6) {
        if (i6 != BR._all) {
            return false;
        }
        synchronized (this) {
            this.mDirtyFlags |= 128;
        }
        return true;
    }

    private boolean onChangeVmDefaultRank(StateFlow<Integer> stateFlow, int i6) {
        if (i6 != BR._all) {
            return false;
        }
        synchronized (this) {
            this.mDirtyFlags |= 2;
        }
        return true;
    }

    private boolean onChangeVmEmptyPage(StateFlow<f> stateFlow, int i6) {
        if (i6 != BR._all) {
            return false;
        }
        synchronized (this) {
            this.mDirtyFlags |= 1;
        }
        return true;
    }

    private boolean onChangeVmIndicatorA11y(StateFlow<Integer> stateFlow, int i6) {
        if (i6 != BR._all) {
            return false;
        }
        synchronized (this) {
            this.mDirtyFlags |= 8;
        }
        return true;
    }

    private boolean onChangeVmIndicatorAlpha(StateFlow<Float> stateFlow, int i6) {
        if (i6 != BR._all) {
            return false;
        }
        synchronized (this) {
            this.mDirtyFlags |= 64;
        }
        return true;
    }

    private boolean onChangeVmLoading(StateFlow<Boolean> stateFlow, int i6) {
        if (i6 != BR._all) {
            return false;
        }
        synchronized (this) {
            this.mDirtyFlags |= 256;
        }
        return true;
    }

    private boolean onChangeVmPageCount(StateFlow<Integer> stateFlow, int i6) {
        if (i6 != BR._all) {
            return false;
        }
        synchronized (this) {
            this.mDirtyFlags |= 16;
        }
        return true;
    }

    private boolean onChangeVmShowMinusOnePage(StateFlow<Boolean> stateFlow, int i6) {
        if (i6 != BR._all) {
            return false;
        }
        synchronized (this) {
            this.mDirtyFlags |= 32;
        }
        return true;
    }

    private boolean onChangeVmState(StateFlow<Integer> stateFlow, int i6) {
        if (i6 != BR._all) {
            return false;
        }
        synchronized (this) {
            this.mDirtyFlags |= 4;
        }
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:16:0x003e  */
    @Override // androidx.databinding.ViewDataBinding
    public void executeBindings() {
        long j10;
        int i6;
        f fVar;
        int iSafeUnbox;
        int i10;
        int iSafeUnbox2;
        boolean zSafeUnbox;
        boolean zSafeUnbox2;
        int iSafeUnbox3;
        f value;
        int iSafeUnbox4;
        int iSafeUnbox5;
        synchronized (this) {
            j10 = this.mDirtyFlags;
            this.mDirtyFlags = 0L;
        }
        FastRecyclerViewModel fastRecyclerViewModel = this.mVm;
        float fSafeUnbox = 0.0f;
        if ((2047 & j10) != 0) {
            if ((j10 & 1537) == 0) {
                value = null;
            } else {
                StateFlow<f> emptyPage = fastRecyclerViewModel != null ? fastRecyclerViewModel.getEmptyPage() : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 0, emptyPage);
                if (emptyPage != null) {
                    value = emptyPage.getValue();
                } else {
                    value = null;
                }
            }
            if ((j10 & 1538) != 0) {
                StateFlow<Integer> defaultRank = fastRecyclerViewModel != null ? fastRecyclerViewModel.getDefaultRank() : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 1, defaultRank);
                iSafeUnbox4 = ViewDataBinding.safeUnbox(defaultRank != null ? defaultRank.getValue() : null);
            } else {
                iSafeUnbox4 = 0;
            }
            if ((j10 & 1540) != 0) {
                StateFlow<Integer> state = fastRecyclerViewModel != null ? fastRecyclerViewModel.getState() : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 2, state);
                iSafeUnbox2 = ViewDataBinding.safeUnbox(state != null ? state.getValue() : null);
            } else {
                iSafeUnbox2 = 0;
            }
            if ((j10 & 1544) != 0) {
                StateFlow<Integer> indicatorA11y = fastRecyclerViewModel != null ? fastRecyclerViewModel.getIndicatorA11y() : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 3, indicatorA11y);
                iSafeUnbox5 = ViewDataBinding.safeUnbox(indicatorA11y != null ? indicatorA11y.getValue() : null);
            } else {
                iSafeUnbox5 = 0;
            }
            if ((j10 & 1552) != 0) {
                StateFlow<Integer> pageCount = fastRecyclerViewModel != null ? fastRecyclerViewModel.getPageCount() : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 4, pageCount);
                iSafeUnbox = ViewDataBinding.safeUnbox(pageCount != null ? pageCount.getValue() : null);
            } else {
                iSafeUnbox = 0;
            }
            if ((j10 & 1568) != 0) {
                StateFlow<Boolean> showMinusOnePage = fastRecyclerViewModel != null ? fastRecyclerViewModel.getShowMinusOnePage() : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 5, showMinusOnePage);
                zSafeUnbox2 = ViewDataBinding.safeUnbox(showMinusOnePage != null ? showMinusOnePage.getValue() : null);
            } else {
                zSafeUnbox2 = false;
            }
            if ((j10 & 1600) != 0) {
                StateFlow<Float> indicatorAlpha = fastRecyclerViewModel != null ? fastRecyclerViewModel.getIndicatorAlpha() : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 6, indicatorAlpha);
                fSafeUnbox = ViewDataBinding.safeUnbox(indicatorAlpha != null ? indicatorAlpha.getValue() : null);
            }
            if ((j10 & 1664) != 0) {
                StateFlow<Integer> currentPage = fastRecyclerViewModel != null ? fastRecyclerViewModel.getCurrentPage() : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 7, currentPage);
                iSafeUnbox3 = ViewDataBinding.safeUnbox(currentPage != null ? currentPage.getValue() : null);
            } else {
                iSafeUnbox3 = 0;
            }
            if ((j10 & 1792) != 0) {
                StateFlow<Boolean> loading = fastRecyclerViewModel != null ? fastRecyclerViewModel.getLoading() : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 8, loading);
                zSafeUnbox = ViewDataBinding.safeUnbox(loading != null ? loading.getValue() : null);
            } else {
                zSafeUnbox = false;
            }
            int i11 = iSafeUnbox5;
            fVar = value;
            i6 = iSafeUnbox4;
            i10 = i11;
        } else {
            fSafeUnbox = 0.0f;
            i6 = 0;
            fVar = null;
            iSafeUnbox = 0;
            i10 = 0;
            iSafeUnbox2 = 0;
            zSafeUnbox = false;
            zSafeUnbox2 = false;
            iSafeUnbox3 = 0;
        }
        if ((1536 & j10) != 0) {
            this.pageIndicator.setViewModel(fastRecyclerViewModel);
        }
        if ((j10 & 1600) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.pageIndicator.setAlpha(fSafeUnbox);
        }
        if ((j10 & 1544) != 0 && ViewDataBinding.getBuildSdkInt() >= 16) {
            this.pageIndicator.setImportantForAccessibility(i10);
        }
        if ((1540 & j10) != 0) {
            PageIndicatorBindingAdapters.setState(this.pageIndicator, iSafeUnbox2);
        }
        if ((j10 & 1537) != 0) {
            PageIndicatorBindingAdapters.setHomeMarker(this.pageIndicator, fVar);
        }
        if ((1568 & j10) != 0) {
            PageIndicatorBindingAdapters.showMinusOnePage(this.pageIndicator, zSafeUnbox2);
        }
        if ((1792 & j10) != 0) {
            PageIndicatorBindingAdapters.loadComplete(this.pageIndicator, zSafeUnbox);
        }
        if ((1552 & j10) != 0) {
            PageIndicatorBindingAdapters.setMarkersCount(this.pageIndicator, iSafeUnbox);
        }
        if ((j10 & 1538) != 0) {
            PageIndicatorBindingAdapters.setHomeMarker(this.pageIndicator, i6);
        }
        if ((j10 & 1664) != 0) {
            PageIndicatorBindingAdapters.setActiveMarker(this.pageIndicator, iSafeUnbox3);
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
            this.mDirtyFlags = QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public boolean onFieldChange(int i6, Object obj, int i10) {
        switch (i6) {
            case 0:
                return onChangeVmEmptyPage((StateFlow) obj, i10);
            case 1:
                return onChangeVmDefaultRank((StateFlow) obj, i10);
            case 2:
                return onChangeVmState((StateFlow) obj, i10);
            case 3:
                return onChangeVmIndicatorA11y((StateFlow) obj, i10);
            case 4:
                return onChangeVmPageCount((StateFlow) obj, i10);
            case 5:
                return onChangeVmShowMinusOnePage((StateFlow) obj, i10);
            case 6:
                return onChangeVmIndicatorAlpha((StateFlow) obj, i10);
            case 7:
                return onChangeVmCurrentPage((StateFlow) obj, i10);
            case 8:
                return onChangeVmLoading((StateFlow) obj, i10);
            default:
                return false;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public boolean setVariable(int i6, Object obj) {
        if (BR.f6489vm != i6) {
            return false;
        }
        setVm((FastRecyclerViewModel) obj);
        return true;
    }

    @Override // com.honeyspace.ui.common.databinding.PageIndicatorBinding
    public void setVm(FastRecyclerViewModel fastRecyclerViewModel) {
        this.mVm = fastRecyclerViewModel;
        synchronized (this) {
            this.mDirtyFlags |= 512;
        }
        notifyPropertyChanged(BR.f6489vm);
        super.requestRebind();
    }

    private PageIndicatorBindingImpl(DataBindingComponent dataBindingComponent, View view, Object[] objArr) {
        super(dataBindingComponent, view, 9, (PageIndicatorView) objArr[0]);
        this.mDirtyFlags = -1L;
        this.pageIndicator.setTag(null);
        setRootTag(view);
        invalidateAll();
    }
}

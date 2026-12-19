package kf;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatRadioButton;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.databinding.adapters.TextViewBindingAdapter;
import androidx.databinding.adapters.ViewBindingAdapter;
import com.honeyspace.ui.common.BindingAdapters;
import com.honeyspace.ui.common.minusonepage.ResourceData;
import com.honeyspace.ui.honeypots.workspace.presentation.MinusOneEditContent;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import com.sec.android.app.launcher.R;
import kotlinx.coroutines.flow.StateFlow;
import lf.r;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends e {

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final SparseIntArray f16493r;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final MinusOneEditContent f16494o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final LinearLayout f16495p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public long f16496q;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f16493r = sparseIntArray;
        sparseIntArray.put(R.id.minus_one_title_radio, 5);
        sparseIntArray.put(R.id.minus_one_preview, 6);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public f(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 7, (ViewDataBinding.IncludedLayouts) null, f16493r);
        super(dataBindingComponent, view, (TextView) objArrMapBindings[2], (TextView) objArrMapBindings[3], (View) objArrMapBindings[6], (AppCompatRadioButton) objArrMapBindings[5], (Button) objArrMapBindings[4]);
        this.f16496q = -1L;
        MinusOneEditContent minusOneEditContent = (MinusOneEditContent) objArrMapBindings[0];
        this.f16494o = minusOneEditContent;
        minusOneEditContent.setTag(null);
        LinearLayout linearLayout = (LinearLayout) objArrMapBindings[1];
        this.f16495p = linearLayout;
        linearLayout.setTag(null);
        this.f16485e.setTag(null);
        this.f16486h.setTag(null);
        this.f16489k.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // kf.e
    public final void c(ResourceData resourceData) {
        this.f16490l = resourceData;
        synchronized (this) {
            this.f16496q |= 4;
        }
        notifyPropertyChanged(53);
        super.requestRebind();
    }

    @Override // kf.e
    public final void d(WorkspaceViewModel workspaceViewModel) {
        this.f16491m = workspaceViewModel;
        synchronized (this) {
            this.f16496q |= 8;
        }
        notifyPropertyChanged(65);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:20:0x009f  */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int iIntValue;
        int i6;
        int iIntValue2;
        int iIntValue3;
        int iIntValue4;
        int i10;
        int iIntValue5;
        synchronized (this) {
            j10 = this.f16496q;
            this.f16496q = 0L;
        }
        ResourceData resourceData = this.f16490l;
        WorkspaceViewModel workspaceViewModel = this.f16491m;
        long j11 = 20 & j10;
        String appName = (j11 == 0 || resourceData == null) ? null : resourceData.getAppName();
        long j12 = j10 & 25;
        int i11 = 0;
        if (j12 == 0) {
            iIntValue = 0;
            i6 = 0;
            iIntValue2 = 0;
            iIntValue3 = 0;
            iIntValue4 = 0;
            i10 = 0;
            iIntValue5 = 0;
        } else {
            StateFlow stateFlowW = workspaceViewModel != null ? workspaceViewModel.W() : null;
            ViewDataBindingKtx.updateStateFlowRegistration(this, 0, stateFlowW);
            r rVar = stateFlowW != null ? (r) stateFlowW.getValue() : null;
            if (rVar != null) {
                int iIntValue6 = ((Number) rVar.T.getValue()).intValue();
                iIntValue = ((Number) rVar.Z.getValue()).intValue();
                int iIntValue7 = ((Number) rVar.R.getValue()).intValue();
                iIntValue2 = ((Number) rVar.P.getValue()).intValue();
                iIntValue4 = ((Number) rVar.Q.getValue()).intValue();
                int iIntValue8 = ((Number) rVar.Y.getValue()).intValue();
                iIntValue5 = ((Number) rVar.X.getValue()).intValue();
                iIntValue3 = ((Number) rVar.S.getValue()).intValue();
                i6 = iIntValue6;
                i11 = iIntValue8;
                i10 = iIntValue7;
            } else {
                iIntValue = 0;
                i6 = 0;
                iIntValue2 = 0;
                iIntValue3 = 0;
                iIntValue4 = 0;
                i10 = 0;
                iIntValue5 = 0;
            }
        }
        if (j12 != 0) {
            BindingAdapters.setLayoutHeight(this.f16494o, i11);
            BindingAdapters.setLayoutWidth(this.f16494o, iIntValue5);
            this.f16495p.setVisibility(iIntValue);
            TextViewBindingAdapter.setTextSize(this.f16485e, iIntValue2);
            TextViewBindingAdapter.setTextSize(this.f16486h, iIntValue4);
            float f10 = iIntValue3;
            ViewBindingAdapter.setPaddingStart(this.f16489k, f10);
            float f11 = i6;
            ViewBindingAdapter.setPaddingTop(this.f16489k, f11);
            ViewBindingAdapter.setPaddingEnd(this.f16489k, f10);
            ViewBindingAdapter.setPaddingBottom(this.f16489k, f11);
            TextViewBindingAdapter.setTextSize(this.f16489k, i10);
        }
        if (j11 != 0) {
            TextViewBindingAdapter.setText(this.f16485e, appName);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f16496q != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f16496q = 16L;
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
            this.f16496q |= 1;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (23 == i6) {
            this.f16492n = (WorkspaceFastRecyclerViewModel) obj;
        } else if (53 == i6) {
            c((ResourceData) obj);
        } else {
            if (65 != i6) {
                return false;
            }
            d((WorkspaceViewModel) obj);
        }
        return true;
    }
}

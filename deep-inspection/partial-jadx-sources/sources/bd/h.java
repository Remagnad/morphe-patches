package bd;

import android.content.Context;
import android.util.Size;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.Toast;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.google.android.material.datepicker.s;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.BindingAdapters;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import com.sec.android.app.launcher.R;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends g implements ed.c {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final s f3774k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f3775l;

    /* JADX WARN: Illegal instructions before constructor call */
    public h(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 2, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        super(dataBindingComponent, view, (FrameLayout) objArrMapBindings[0], (ImageView) objArrMapBindings[1]);
        this.f3775l = -1L;
        this.f3771e.setTag(null);
        this.f3772h.setTag(null);
        setRootTag(view);
        this.f3774k = new s(1, 4, this);
        invalidateAll();
    }

    @Override // ed.c
    public final void _internalCallbackOnClick(int i6, View view) {
        StackedWidgetViewModel stackedWidgetViewModel = this.f3773i;
        if (stackedWidgetViewModel != null) {
            stackedWidgetViewModel.getClass();
            gi.k.m(view, "view");
            if (stackedWidgetViewModel.j()) {
                if (stackedWidgetViewModel.Z == null) {
                    stackedWidgetViewModel.Z = BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(view), null, null, new hd.j(stackedWidgetViewModel, null), 3, null);
                    return;
                } else {
                    LogTagBuildersKt.info(stackedWidgetViewModel, "skip as widget list is already being shown");
                    return;
                }
            }
            Context context = stackedWidgetViewModel.f7126e;
            String quantityString = context.getResources().getQuantityString(R.plurals.cannot_add_to_stacked_widget, 7, 7);
            gi.k.l(quantityString, "context.resources.getQua…_MAX_ITEM_COUNT\n        )");
            Toast.makeText(context, quantityString, 0).show();
            SALogging.insertEventLog$default(stackedWidgetViewModel.f7139m, stackedWidgetViewModel.f7126e, SALogging.Constants.Screen.EDIT_STACKED_WIDGETS, SALogging.Constants.Event.STACKED_WIDGET_ADD_MAXIMUM, 0L, null, null, 56, null);
        }
    }

    @Override // bd.g
    public final void c(StackedWidgetViewModel stackedWidgetViewModel) {
        this.f3773i = stackedWidgetViewModel;
        synchronized (this) {
            this.f3775l |= 1;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        float f10;
        int i6;
        int height;
        Size sizeN;
        float f11;
        int iA;
        cd.d dVar;
        synchronized (this) {
            j10 = this.f3775l;
            this.f3775l = 0L;
        }
        StackedWidgetViewModel stackedWidgetViewModel = this.f3773i;
        long j11 = 3 & j10;
        float f12 = 0.0f;
        int width = 0;
        if (j11 != 0) {
            if (stackedWidgetViewModel != null) {
                cd.c cVar = (cd.c) stackedWidgetViewModel.f7148u.getValue();
                if (cVar == null || (dVar = cVar.f4520b) == null) {
                    iA = 0;
                } else {
                    cd.g gVar = stackedWidgetViewModel.f7146s;
                    if ((gVar != null ? gVar.f4547c : 0) <= 1) {
                        switch (dVar.f4522e) {
                            case 0:
                                if (dVar.f4513b) {
                                    iA = dVar.a(R.dimen.stacked_widget_edit_plus_image_button_small_size);
                                    break;
                                }
                            default:
                                iA = dVar.f4515d;
                                break;
                        }
                    } else {
                        iA = dVar.f4514c;
                    }
                }
                sizeN = stackedWidgetViewModel.n();
                f10 = stackedWidgetViewModel.j() ? 1.0f : 0.6f;
                f11 = stackedWidgetViewModel.j() ? 1.0f : 0.5f;
            } else {
                sizeN = null;
                f11 = 0.0f;
                f10 = 0.0f;
                iA = 0;
            }
            if (sizeN != null) {
                width = sizeN.getWidth();
                height = sizeN.getHeight();
            } else {
                height = 0;
            }
            int i10 = iA;
            f12 = f11;
            i6 = i10;
        } else {
            f10 = 0.0f;
            i6 = 0;
            height = 0;
        }
        if (j11 != 0) {
            if (ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f3771e.setAlpha(f12);
                this.f3772h.setAlpha(f10);
            }
            BindingAdapters.setLayoutHeight(this.f3771e, height);
            BindingAdapters.setLayoutWidth(this.f3771e, width);
            BindingAdapters.setLayoutHeight(this.f3772h, i6);
            BindingAdapters.setLayoutWidth(this.f3772h, i6);
        }
        if ((j10 & 2) != 0) {
            this.f3771e.setOnClickListener(this.f3774k);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f3775l != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f3775l = 2L;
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
        c((StackedWidgetViewModel) obj);
        return true;
    }
}

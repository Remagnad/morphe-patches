package androidx.picker.features.composable.widget;

import android.view.View;
import androidx.appcompat.widget.SwitchCompat;
import androidx.compose.ui.platform.e;
import androidx.picker.features.composable.ActionableComposableViewHolder;
import androidx.picker.loader.select.SelectableItem;
import com.sec.android.app.launcher.R;
import gi.k;
import kotlinx.coroutines.DisposableHandle;
import p2.h;

/* JADX INFO: loaded from: classes.dex */
public final class ComposableSwitchViewHolder extends ActionableComposableViewHolder {
    private DisposableHandle disposableHandle;
    private final View divider;
    private Boolean hasCustomClickListener;

    /* JADX INFO: renamed from: switch, reason: not valid java name */
    private final SwitchCompat f1switch;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ComposableSwitchViewHolder(View view) {
        super(view);
        k.m(view, "frameView");
        View viewFindViewById = view.findViewById(R.id.switch_widget);
        k.j(viewFindViewById);
        this.f1switch = (SwitchCompat) viewFindViewById;
        View viewFindViewById2 = view.findViewById(R.id.switch_divider_widget);
        k.j(viewFindViewById2);
        this.divider = viewFindViewById2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: bindData$lambda-0, reason: not valid java name */
    public static final Boolean m27bindData$lambda0(SelectableItem selectableItem, ComposableSwitchViewHolder composableSwitchViewHolder) {
        k.m(selectableItem, "$selectableItem");
        k.m(composableSwitchViewHolder, "this$0");
        selectableItem.setValue(Boolean.valueOf(!composableSwitchViewHolder.f1switch.isChecked()));
        return Boolean.TRUE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: bindData$lambda-1, reason: not valid java name */
    public static final void m28bindData$lambda1(SelectableItem selectableItem, ComposableSwitchViewHolder composableSwitchViewHolder, View view) {
        k.m(selectableItem, "$selectableItem");
        k.m(composableSwitchViewHolder, "this$0");
        selectableItem.setValue(Boolean.valueOf(composableSwitchViewHolder.f1switch.isChecked()));
    }

    private final void setHasCustomClickListener(Boolean bool) {
        this.hasCustomClickListener = bool;
        this.divider.setVisibility(k.d(bool, Boolean.TRUE) ? 0 : 8);
    }

    @Override // androidx.picker.features.composable.ActionableComposableViewHolder, androidx.picker.features.composable.ComposableViewHolder
    public void bindData(h hVar) {
        SelectableItem selectableItem;
        k.m(hVar, "viewData");
        p2.c cVar = hVar instanceof p2.c ? (p2.c) hVar : null;
        if (cVar == null || (selectableItem = cVar.f19583c) == null) {
            return;
        }
        DisposableHandle disposableHandle = this.disposableHandle;
        if (disposableHandle != null) {
            disposableHandle.dispose();
        }
        this.disposableHandle = selectableItem.bind(new e(12, this));
        setDoAction(new h2.a(selectableItem, this, 3));
        this.f1switch.setOnClickListener(new v1.d(6, selectableItem, this));
    }

    @Override // androidx.picker.features.composable.ActionableComposableViewHolder, androidx.picker.features.composable.ComposableViewHolder
    public void onBind(View view) {
        k.m(view, "itemView");
        if (this.hasCustomClickListener == null) {
            setHasCustomClickListener(Boolean.valueOf(view.hasOnClickListeners()));
        }
        k9.c.F0(this.f1switch, k.d(this.hasCustomClickListener, Boolean.TRUE));
        super.onBind(view);
    }

    @Override // androidx.picker.features.composable.ActionableComposableViewHolder, androidx.picker.features.composable.ComposableViewHolder
    public void onViewRecycled(View view) {
        k.m(view, "itemView");
        super.onViewRecycled(view);
        this.f1switch.setOnClickListener(null);
        DisposableHandle disposableHandle = this.disposableHandle;
        if (disposableHandle != null) {
            disposableHandle.dispose();
        }
        setHasCustomClickListener(null);
    }
}

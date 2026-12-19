package androidx.picker.features.composable.left;

import android.view.View;
import android.widget.RadioButton;
import androidx.compose.ui.platform.e;
import androidx.picker.features.composable.ActionableComposableViewHolder;
import androidx.picker.loader.select.SelectableItem;
import gi.k;
import h2.a;
import kotlinx.coroutines.DisposableHandle;
import p2.c;
import p2.h;
import v1.d;

/* JADX INFO: loaded from: classes.dex */
public final class ComposableRadioButtonViewHolder extends ActionableComposableViewHolder {
    private DisposableHandle disposableHandle;
    private final RadioButton radioButton;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ComposableRadioButtonViewHolder(View view) {
        super(view);
        k.m(view, "frameView");
        this.radioButton = (RadioButton) view;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: bindData$lambda-0, reason: not valid java name */
    public static final void m14bindData$lambda0(SelectableItem selectableItem, ComposableRadioButtonViewHolder composableRadioButtonViewHolder, View view) {
        k.m(selectableItem, "$selectableItem");
        k.m(composableRadioButtonViewHolder, "this$0");
        selectableItem.setValue(Boolean.valueOf(composableRadioButtonViewHolder.radioButton.isChecked()));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: bindData$lambda-1, reason: not valid java name */
    public static final Boolean m15bindData$lambda1(SelectableItem selectableItem, ComposableRadioButtonViewHolder composableRadioButtonViewHolder) {
        k.m(selectableItem, "$selectableItem");
        k.m(composableRadioButtonViewHolder, "this$0");
        selectableItem.setValue(Boolean.valueOf(!composableRadioButtonViewHolder.radioButton.isChecked()));
        return Boolean.TRUE;
    }

    @Override // androidx.picker.features.composable.ActionableComposableViewHolder, androidx.picker.features.composable.ComposableViewHolder
    public void bindData(h hVar) {
        SelectableItem selectableItem;
        k.m(hVar, "viewData");
        c cVar = hVar instanceof c ? (c) hVar : null;
        if (cVar == null || (selectableItem = cVar.f19583c) == null) {
            return;
        }
        DisposableHandle disposableHandle = this.disposableHandle;
        if (disposableHandle != null) {
            disposableHandle.dispose();
        }
        this.disposableHandle = selectableItem.bind(new e(9, this));
        this.radioButton.setOnClickListener(new d(2, selectableItem, this));
        setDoAction(new a(selectableItem, this, 1));
    }

    @Override // androidx.picker.features.composable.ActionableComposableViewHolder, androidx.picker.features.composable.ComposableViewHolder
    public void onBind(View view) {
        k.m(view, "itemView");
        k9.c.F0(this.radioButton, view.hasOnClickListeners());
        super.onBind(view);
    }

    @Override // androidx.picker.features.composable.ActionableComposableViewHolder, androidx.picker.features.composable.ComposableViewHolder
    public void onViewRecycled(View view) {
        k.m(view, "itemView");
        super.onViewRecycled(view);
        this.radioButton.setOnClickListener(null);
        DisposableHandle disposableHandle = this.disposableHandle;
        if (disposableHandle != null) {
            disposableHandle.dispose();
        }
    }
}

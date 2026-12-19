package androidx.picker.features.composable.left;

import android.view.View;
import android.widget.CheckBox;
import androidx.compose.ui.platform.e;
import androidx.picker.features.composable.ActionableComposableViewHolder;
import androidx.picker.loader.select.SelectableItem;
import gi.k;
import h2.a;
import k9.c;
import kotlinx.coroutines.DisposableHandle;
import n2.f;
import p2.h;
import v1.d;

/* JADX INFO: loaded from: classes.dex */
public final class ComposableCheckBoxViewHolder extends ActionableComposableViewHolder {
    private final CheckBox checkBox;
    private DisposableHandle disposableHandle;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ComposableCheckBoxViewHolder(View view) {
        super(view);
        k.m(view, "frameView");
        this.checkBox = (CheckBox) view;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: bindData$lambda-0, reason: not valid java name */
    public static final void m12bindData$lambda0(SelectableItem selectableItem, ComposableCheckBoxViewHolder composableCheckBoxViewHolder, View view) {
        k.m(selectableItem, "$selectableItem");
        k.m(composableCheckBoxViewHolder, "this$0");
        selectableItem.setValue(Boolean.valueOf(composableCheckBoxViewHolder.checkBox.isChecked()));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: bindData$lambda-1, reason: not valid java name */
    public static final Boolean m13bindData$lambda1(SelectableItem selectableItem, ComposableCheckBoxViewHolder composableCheckBoxViewHolder) {
        k.m(selectableItem, "$selectableItem");
        k.m(composableCheckBoxViewHolder, "this$0");
        selectableItem.setValue(Boolean.valueOf(!composableCheckBoxViewHolder.checkBox.isChecked()));
        return Boolean.TRUE;
    }

    @Override // androidx.picker.features.composable.ActionableComposableViewHolder, androidx.picker.features.composable.ComposableViewHolder
    public void bindData(h hVar) {
        SelectableItem selectableItemN;
        k.m(hVar, "viewData");
        f fVar = hVar instanceof f ? (f) hVar : null;
        if (fVar == null || (selectableItemN = fVar.n()) == null) {
            return;
        }
        DisposableHandle disposableHandle = this.disposableHandle;
        if (disposableHandle != null) {
            disposableHandle.dispose();
        }
        this.disposableHandle = selectableItemN.bind(new e(8, this));
        this.checkBox.setOnClickListener(new d(1, selectableItemN, this));
        setDoAction(new a(selectableItemN, this, 0));
    }

    @Override // androidx.picker.features.composable.ActionableComposableViewHolder, androidx.picker.features.composable.ComposableViewHolder
    public void onBind(View view) {
        k.m(view, "itemView");
        c.F0(this.checkBox, view.hasOnClickListeners());
        super.onBind(view);
    }

    @Override // androidx.picker.features.composable.ActionableComposableViewHolder, androidx.picker.features.composable.ComposableViewHolder
    public void onViewRecycled(View view) {
        k.m(view, "itemView");
        super.onViewRecycled(view);
        this.checkBox.setOnClickListener(null);
        DisposableHandle disposableHandle = this.disposableHandle;
        if (disposableHandle != null) {
            disposableHandle.dispose();
        }
    }
}

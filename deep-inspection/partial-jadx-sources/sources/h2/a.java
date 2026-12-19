package h2;

import androidx.picker.features.composable.ActionableComposableViewHolder;
import androidx.picker.features.composable.left.ComposableCheckBoxViewHolder;
import androidx.picker.features.composable.left.ComposableRadioButtonViewHolder;
import androidx.picker.features.composable.widget.ComposableAllAppSwitchViewHolder;
import androidx.picker.features.composable.widget.ComposableSwitchViewHolder;
import androidx.picker.loader.select.SelectableItem;
import x0.h;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements h {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f12633e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SelectableItem f12634h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ActionableComposableViewHolder f12635i;

    public /* synthetic */ a(ComposableAllAppSwitchViewHolder composableAllAppSwitchViewHolder, SelectableItem selectableItem) {
        this.f12633e = 2;
        this.f12635i = composableAllAppSwitchViewHolder;
        this.f12634h = selectableItem;
    }

    @Override // x0.h
    public final Object get() {
        int i6 = this.f12633e;
        SelectableItem selectableItem = this.f12634h;
        ActionableComposableViewHolder actionableComposableViewHolder = this.f12635i;
        switch (i6) {
            case 0:
                return ComposableCheckBoxViewHolder.m13bindData$lambda1(selectableItem, (ComposableCheckBoxViewHolder) actionableComposableViewHolder);
            case 1:
                return ComposableRadioButtonViewHolder.m15bindData$lambda1(selectableItem, (ComposableRadioButtonViewHolder) actionableComposableViewHolder);
            case 2:
                return ComposableAllAppSwitchViewHolder.m25bindData$lambda5((ComposableAllAppSwitchViewHolder) actionableComposableViewHolder, selectableItem);
            default:
                return ComposableSwitchViewHolder.m27bindData$lambda0(selectableItem, (ComposableSwitchViewHolder) actionableComposableViewHolder);
        }
    }

    public /* synthetic */ a(SelectableItem selectableItem, ActionableComposableViewHolder actionableComposableViewHolder, int i6) {
        this.f12633e = i6;
        this.f12634h = selectableItem;
        this.f12635i = actionableComposableViewHolder;
    }
}

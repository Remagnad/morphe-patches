package androidx.picker.features.composable;

import android.view.View;
import e2.a;
import gi.k;
import x0.h;

/* JADX INFO: loaded from: classes.dex */
public abstract class ActionableComposableViewHolder extends ComposableViewHolder {
    private h doAction;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ActionableComposableViewHolder(View view) {
        super(view);
        k.m(view, "frameView");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: onBind$lambda-0, reason: not valid java name */
    public static final void m11onBind$lambda0(ActionableComposableViewHolder actionableComposableViewHolder, View view) {
        k.m(actionableComposableViewHolder, "this$0");
        h doAction = actionableComposableViewHolder.getDoAction();
        if (doAction != null) {
        }
    }

    @Override // androidx.picker.features.composable.ComposableViewHolder
    public abstract void bindData(p2.h hVar);

    public h getDoAction() {
        return this.doAction;
    }

    @Override // androidx.picker.features.composable.ComposableViewHolder
    public void onBind(View view) {
        k.m(view, "itemView");
        super.onBind(view);
        if (getDoAction() == null || view.hasOnClickListeners()) {
            return;
        }
        view.setOnClickListener(new a(0, this));
    }

    @Override // androidx.picker.features.composable.ComposableViewHolder
    public void onViewRecycled(View view) {
        k.m(view, "itemView");
        super.onViewRecycled(view);
        if (getDoAction() != null) {
            view.setOnClickListener(null);
        }
        setDoAction(null);
    }

    public void setDoAction(h hVar) {
        this.doAction = hVar;
    }
}

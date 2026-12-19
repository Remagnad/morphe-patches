package androidx.picker.features.composable.custom;

import android.view.View;
import androidx.picker.features.composable.ComposableViewHolder;
import gi.k;
import n2.d;
import p2.c;
import p2.h;

/* JADX INFO: loaded from: classes.dex */
public abstract class CustomViewHolder extends ComposableViewHolder {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public CustomViewHolder(View view) {
        super(view);
        k.m(view, "frameView");
    }

    public abstract void bindData(d dVar);

    @Override // androidx.picker.features.composable.ComposableViewHolder
    public void bindData(h hVar) {
        k.m(hVar, "viewData");
        if (hVar instanceof c) {
            bindData(((c) hVar).f19581a);
        }
    }
}

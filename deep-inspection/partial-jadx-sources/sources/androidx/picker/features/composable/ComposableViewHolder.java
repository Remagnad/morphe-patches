package androidx.picker.features.composable;

import android.view.View;
import gi.k;
import p2.h;
import t1.c;

/* JADX INFO: loaded from: classes.dex */
public abstract class ComposableViewHolder {
    private final View frameView;

    public ComposableViewHolder(View view) {
        k.m(view, "frameView");
        this.frameView = view;
    }

    public void bindAdapter(c cVar) {
        k.m(cVar, "adapter");
    }

    public abstract void bindData(h hVar);

    public final View getFrameView() {
        return this.frameView;
    }

    public void onBind(View view) {
        k.m(view, "itemView");
    }

    public void onViewRecycled(View view) {
        k.m(view, "itemView");
    }
}

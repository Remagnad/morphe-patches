package androidx.picker.features.composable.icon;

import android.view.View;
import android.widget.ImageView;
import androidx.picker.features.composable.ComposableViewHolder;
import com.facebook.shimmer.ShimmerFrameLayout;
import com.sec.android.app.launcher.R;
import gi.k;
import k9.a;
import kotlinx.coroutines.DisposableHandle;
import p2.c;
import p2.e;
import p2.h;

/* JADX INFO: loaded from: classes.dex */
public final class ComposableIconViewHolder extends ComposableViewHolder {
    private DisposableHandle disposableHandle;
    private final ImageView iconView;
    private final ShimmerFrameLayout shimmerLayout;
    private final ImageView subIconView;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ComposableIconViewHolder(View view) {
        super(view);
        k.m(view, "frameView");
        View viewFindViewById = view.findViewById(R.id.shimmerFrameLayout);
        k.l(viewFindViewById, "frameView.findViewById(R.id.shimmerFrameLayout)");
        this.shimmerLayout = (ShimmerFrameLayout) viewFindViewById;
        View viewFindViewById2 = view.findViewById(R.id.icon);
        k.j(viewFindViewById2);
        this.iconView = (ImageView) viewFindViewById2;
        View viewFindViewById3 = view.findViewById(R.id.sub_icon);
        k.j(viewFindViewById3);
        this.subIconView = (ImageView) viewFindViewById3;
    }

    @Override // androidx.picker.features.composable.ComposableViewHolder
    public void bindData(h hVar) {
        k.m(hVar, "viewData");
        if (!(hVar instanceof c)) {
            if (hVar instanceof e) {
                this.iconView.setImageDrawable(((e) hVar).f19588a.f18537b);
            }
        } else {
            c cVar = (c) hVar;
            if (cVar.getIcon() != null) {
                this.iconView.setImageDrawable(cVar.getIcon());
            } else {
                this.disposableHandle = a.e0(this.iconView, cVar.f19582b, this.shimmerLayout);
            }
            this.subIconView.setImageDrawable(cVar.k());
        }
    }

    @Override // androidx.picker.features.composable.ComposableViewHolder
    public void onViewRecycled(View view) {
        k.m(view, "itemView");
        super.onViewRecycled(view);
        this.iconView.setImageDrawable(null);
        this.subIconView.setImageDrawable(null);
        DisposableHandle disposableHandle = this.disposableHandle;
        if (disposableHandle != null) {
            disposableHandle.dispose();
        }
    }
}

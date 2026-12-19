package androidx.picker.features.composable.widget;

import android.view.View;
import android.widget.ImageButton;
import androidx.picker.features.composable.ActionableComposableViewHolder;
import com.sec.android.app.launcher.R;
import gi.k;
import p2.h;

/* JADX INFO: loaded from: classes.dex */
public final class ComposableActionViewHolder extends ActionableComposableViewHolder {
    private final View divider;
    private Boolean hasCustomClickListener;
    private final ImageButton imageButton;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ComposableActionViewHolder(View view) {
        super(view);
        k.m(view, "frameView");
        View viewFindViewById = view.findViewById(R.id.image_button);
        k.j(viewFindViewById);
        this.imageButton = (ImageButton) viewFindViewById;
        View viewFindViewById2 = view.findViewById(R.id.switch_divider_widget);
        k.j(viewFindViewById2);
        this.divider = viewFindViewById2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: bindData$lambda-1$lambda-0, reason: not valid java name */
    public static final void m18bindData$lambda1$lambda0(um.c cVar, h hVar, View view) {
        k.m(cVar, "$actionClick");
        k.m(hVar, "$viewData");
        cVar.invoke(hVar);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: bindData$lambda-2, reason: not valid java name */
    public static final Boolean m19bindData$lambda2(p2.c cVar) {
        k.m(cVar, "$appInfoViewData");
        return Boolean.TRUE;
    }

    private final void setHasCustomClickListener(Boolean bool) {
        this.hasCustomClickListener = bool;
        this.divider.setVisibility(k.d(bool, Boolean.TRUE) ? 0 : 8);
    }

    @Override // androidx.picker.features.composable.ActionableComposableViewHolder, androidx.picker.features.composable.ComposableViewHolder
    public void bindData(h hVar) {
        k.m(hVar, "viewData");
        final p2.c cVar = (p2.c) hVar;
        this.imageButton.setImageDrawable(cVar.e());
        um.c cVar2 = cVar.f19585e;
        if (cVar2 != null) {
            this.imageButton.setOnClickListener(new v1.d(3, cVar2, hVar));
        }
        setDoAction(new x0.h() { // from class: androidx.picker.features.composable.widget.a
            @Override // x0.h
            public final Object get() {
                return ComposableActionViewHolder.m19bindData$lambda2(cVar);
            }
        });
    }

    @Override // androidx.picker.features.composable.ActionableComposableViewHolder, androidx.picker.features.composable.ComposableViewHolder
    public void onBind(View view) {
        k.m(view, "itemView");
        if (this.hasCustomClickListener == null) {
            setHasCustomClickListener(Boolean.valueOf(view.hasOnClickListeners()));
        }
        super.onBind(view);
    }

    @Override // androidx.picker.features.composable.ActionableComposableViewHolder, androidx.picker.features.composable.ComposableViewHolder
    public void onViewRecycled(View view) {
        k.m(view, "itemView");
        super.onViewRecycled(view);
        this.imageButton.setOnClickListener(null);
    }
}

package androidx.picker.features.composable.title;

import android.text.TextUtils;
import android.view.View;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.picker.features.composable.ComposableViewHolder;
import androidx.picker.features.observable.ObservableProperty;
import androidx.picker.loader.select.SelectableItem;
import bn.o;
import com.sec.android.app.launcher.R;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import k9.c;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.q;
import kotlinx.coroutines.DisposableHandle;
import mm.d;
import p2.e;
import p2.h;
import v1.g;
import v1.i;

/* JADX INFO: loaded from: classes.dex */
public final class ComposableTitleViewHolder extends ComposableViewHolder {
    static final /* synthetic */ o[] $$delegatedProperties;
    private int currentLayoutId;
    private DisposableHandle disposableHandle;
    private final TextView extraTitleView;
    private final d highlightColor$delegate;
    private final d subLabelDescriptionColor$delegate;
    private final d subLabelValueColor$delegate;
    private final TextView summaryView;
    private final TextView titleView;

    static {
        q qVar = new q(ComposableTitleViewHolder.class, "highlightText", "<v#0>");
        a0.f16605a.getClass();
        $$delegatedProperties = new o[]{qVar};
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ComposableTitleViewHolder(View view) {
        super(view);
        k.m(view, "frameView");
        View viewFindViewById = view.findViewById(R.id.title);
        k.j(viewFindViewById);
        TextView textView = (TextView) viewFindViewById;
        c.q0(textView);
        this.titleView = textView;
        View viewFindViewById2 = view.findViewById(R.id.summary);
        k.j(viewFindViewById2);
        TextView textView2 = (TextView) viewFindViewById2;
        c.q0(textView2);
        this.summaryView = textView2;
        View viewFindViewById3 = view.findViewById(R.id.extra_label);
        k.j(viewFindViewById3);
        TextView textView3 = (TextView) viewFindViewById3;
        c.q0(textView3);
        this.extraTitleView = textView3;
        this.highlightColor$delegate = k.G(new i(view, 1));
        this.subLabelValueColor$delegate = k.G(new i(view, 3));
        this.subLabelDescriptionColor$delegate = k.G(new i(view, 2));
        this.currentLayoutId = R.layout.picker_app_composable_frame_title_single;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void adjustLayout(boolean z2) {
        if (getFrameView() instanceof ConstraintLayout) {
            androidx.constraintlayout.widget.o oVar = new androidx.constraintlayout.widget.o();
            oVar.c(((ConstraintLayout) getFrameView()).getContext(), this.currentLayoutId);
            oVar.a((ConstraintLayout) getFrameView());
            getFrameView().getLayoutParams().height = getLayoutHeight(z2);
        }
    }

    /* JADX INFO: renamed from: bindData$lambda-4, reason: not valid java name */
    private static final String m16bindData$lambda4(ObservableProperty<String> observableProperty) {
        return observableProperty.getValue(null, $$delegatedProperties[0]);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: bindData$lambda-6, reason: not valid java name */
    public static final void m17bindData$lambda6(List list) {
        k.m(list, "$disposableHandleList");
        Iterator it = list.iterator();
        while (it.hasNext()) {
            ((DisposableHandle) it.next()).dispose();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int getHighlightColor() {
        return ((Number) this.highlightColor$delegate.getValue()).intValue();
    }

    private final int getLayoutHeight(boolean z2) {
        return z2 ? getFrameView().getResources().getDimensionPixelOffset(R.dimen.picker_app_list_sub_label_height) : getFrameView().getResources().getDimensionPixelOffset(R.dimen.picker_app_list_single_line_height);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int getLayoutId(boolean z2) {
        return z2 ? R.layout.picker_app_composable_frame_title_sublabel : R.layout.picker_app_composable_frame_title_single;
    }

    private final int getSubLabelDescriptionColor() {
        return ((Number) this.subLabelDescriptionColor$delegate.getValue()).intValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean getSubLabelShowState(h hVar) {
        if (!(hVar instanceof p2.c)) {
            return false;
        }
        p2.c cVar = (p2.c) hVar;
        return (cVar.d() == 5 && cVar.h() && !cVar.g()) ? false : true;
    }

    private final int getSubLabelValueColor() {
        return ((Number) this.subLabelValueColor$delegate.getValue()).intValue();
    }

    @Override // androidx.picker.features.composable.ComposableViewHolder
    public void bindData(h hVar) {
        DisposableHandle disposableHandleRegisterAfterChangeUpdateListener;
        k.m(hVar, "viewData");
        DisposableHandle disposableHandle = this.disposableHandle;
        if (disposableHandle != null) {
            disposableHandle.dispose();
        }
        ArrayList arrayList = new ArrayList();
        boolean z2 = hVar instanceof p2.c;
        if (z2) {
            p2.c cVar = (p2.c) hVar;
            boolean z3 = !TextUtils.isEmpty(cVar.m()) && getSubLabelShowState(hVar);
            int layoutId = getLayoutId(z3);
            if (this.currentLayoutId != layoutId) {
                this.currentLayoutId = layoutId;
                adjustLayout(z3);
            }
            this.titleView.setText(cVar.getLabel());
            this.summaryView.setText(cVar.m());
            this.extraTitleView.setText(cVar.i());
            this.summaryView.setTextColor(cVar.h() ? getSubLabelValueColor() : getSubLabelDescriptionColor());
            SelectableItem selectableItem = cVar.f19583c;
            if (selectableItem != null && (disposableHandleRegisterAfterChangeUpdateListener = selectableItem.registerAfterChangeUpdateListener(new a2.c(7, hVar, this))) != null) {
                arrayList.add(disposableHandleRegisterAfterChangeUpdateListener);
            }
        } else if (hVar instanceof e) {
            this.titleView.setText(((e) hVar).f19588a.f18538c);
        } else if (hVar instanceof p2.a) {
            TextView textView = this.titleView;
            textView.setText(textView.getContext().getResources().getText(R.string.title_all_apps));
        }
        if (z2) {
            ObservableProperty observableProperty = ((p2.c) hVar).f19587g;
            c.N0(this.titleView, m16bindData$lambda4(observableProperty), getHighlightColor());
            DisposableHandle disposableHandleBind = observableProperty.bind(new androidx.compose.ui.platform.e(10, this));
            if (disposableHandleBind != null) {
                arrayList.add(disposableHandleBind);
            }
        }
        this.disposableHandle = new g(arrayList, 3);
    }

    @Override // androidx.picker.features.composable.ComposableViewHolder
    public void onViewRecycled(View view) {
        k.m(view, "itemView");
        super.onViewRecycled(view);
        DisposableHandle disposableHandle = this.disposableHandle;
        if (disposableHandle != null) {
            disposableHandle.dispose();
        }
    }
}

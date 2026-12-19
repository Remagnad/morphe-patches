package androidx.picker.features.composable.widget;

import android.view.MotionEvent;
import android.view.View;
import android.view.accessibility.AccessibilityManager;
import android.widget.CompoundButton;
import androidx.appcompat.widget.SwitchCompat;
import androidx.compose.ui.platform.e;
import androidx.picker.features.composable.ActionableComposableViewHolder;
import androidx.picker.loader.select.SelectableItem;
import bn.o;
import com.sec.android.app.launcher.R;
import gi.k;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.l;
import kotlinx.coroutines.DisposableHandle;
import p2.h;

/* JADX INFO: loaded from: classes.dex */
public final class ComposableAllAppSwitchViewHolder extends ActionableComposableViewHolder {
    static final /* synthetic */ o[] $$delegatedProperties;
    private DisposableHandle disposableHandle;
    private final View divider;
    private boolean fromUser;

    /* JADX INFO: renamed from: switch, reason: not valid java name */
    private final SwitchCompat f0switch;

    static {
        l lVar = new l(ComposableAllAppSwitchViewHolder.class, "selected");
        a0.f16605a.getClass();
        $$delegatedProperties = new o[]{lVar};
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ComposableAllAppSwitchViewHolder(View view) {
        super(view);
        k.m(view, "frameView");
        View viewFindViewById = view.findViewById(R.id.switch_widget);
        k.j(viewFindViewById);
        this.f0switch = (SwitchCompat) viewFindViewById;
        View viewFindViewById2 = view.findViewById(R.id.switch_divider_widget);
        k.j(viewFindViewById2);
        this.divider = viewFindViewById2;
    }

    /* JADX INFO: renamed from: bindData$lambda-0, reason: not valid java name */
    private static final boolean m20bindData$lambda0(SelectableItem selectableItem) {
        return selectableItem.getValue(null, $$delegatedProperties[0]).booleanValue();
    }

    /* JADX INFO: renamed from: bindData$lambda-1, reason: not valid java name */
    private static final void m21bindData$lambda1(SelectableItem selectableItem, boolean z2) {
        selectableItem.setValue(null, $$delegatedProperties[0], Boolean.valueOf(z2));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: bindData$lambda-2, reason: not valid java name */
    public static final void m22bindData$lambda2(ComposableAllAppSwitchViewHolder composableAllAppSwitchViewHolder, SelectableItem selectableItem, View view) {
        k.m(composableAllAppSwitchViewHolder, "this$0");
        k.m(selectableItem, "$selected$delegate");
        m21bindData$lambda1(selectableItem, composableAllAppSwitchViewHolder.f0switch.isChecked());
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: bindData$lambda-3, reason: not valid java name */
    public static final boolean m23bindData$lambda3(ComposableAllAppSwitchViewHolder composableAllAppSwitchViewHolder, View view, MotionEvent motionEvent) {
        k.m(composableAllAppSwitchViewHolder, "this$0");
        composableAllAppSwitchViewHolder.fromUser = true;
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: bindData$lambda-4, reason: not valid java name */
    public static final void m24bindData$lambda4(ComposableAllAppSwitchViewHolder composableAllAppSwitchViewHolder, SelectableItem selectableItem, CompoundButton compoundButton, boolean z2) {
        k.m(composableAllAppSwitchViewHolder, "this$0");
        k.m(selectableItem, "$selected$delegate");
        if (composableAllAppSwitchViewHolder.fromUser) {
            m21bindData$lambda1(selectableItem, z2);
        }
        composableAllAppSwitchViewHolder.fromUser = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: bindData$lambda-5, reason: not valid java name */
    public static final Boolean m25bindData$lambda5(ComposableAllAppSwitchViewHolder composableAllAppSwitchViewHolder, SelectableItem selectableItem) {
        k.m(composableAllAppSwitchViewHolder, "this$0");
        k.m(selectableItem, "$selected$delegate");
        m21bindData$lambda1(selectableItem, !composableAllAppSwitchViewHolder.f0switch.isChecked());
        return Boolean.TRUE;
    }

    @Override // androidx.picker.features.composable.ActionableComposableViewHolder, androidx.picker.features.composable.ComposableViewHolder
    public void bindData(h hVar) {
        k.m(hVar, "viewData");
        p2.a aVar = (p2.a) hVar;
        DisposableHandle disposableHandle = this.disposableHandle;
        if (disposableHandle != null) {
            disposableHandle.dispose();
        }
        e eVar = new e(11, this);
        SelectableItem selectableItem = aVar.f19579a;
        this.disposableHandle = selectableItem.bind(eVar);
        this.f0switch.setChecked(m20bindData$lambda0(selectableItem));
        this.f0switch.setOnClickListener(new v1.d(this, selectableItem));
        int i6 = 0;
        this.f0switch.setOnTouchListener(new b(i6, this));
        this.f0switch.setOnCheckedChangeListener(new c(i6, this, selectableItem));
        this.divider.setVisibility(8);
        setDoAction(new h2.a(this, selectableItem));
    }

    @Override // androidx.picker.features.composable.ActionableComposableViewHolder, androidx.picker.features.composable.ComposableViewHolder
    public void onBind(View view) {
        k.m(view, "itemView");
        super.onBind(view);
        Object systemService = view.getContext().getSystemService("accessibility");
        AccessibilityManager accessibilityManager = systemService instanceof AccessibilityManager ? (AccessibilityManager) systemService : null;
        if (accessibilityManager == null || !accessibilityManager.isEnabled()) {
            return;
        }
        this.f0switch.setFocusable(false);
        this.f0switch.setClickable(false);
        view.setContentDescription(null);
    }

    @Override // androidx.picker.features.composable.ActionableComposableViewHolder, androidx.picker.features.composable.ComposableViewHolder
    public void onViewRecycled(View view) {
        k.m(view, "itemView");
        super.onViewRecycled(view);
        this.f0switch.setOnCheckedChangeListener(null);
        this.f0switch.setOnTouchListener(null);
        this.fromUser = false;
        DisposableHandle disposableHandle = this.disposableHandle;
        if (disposableHandle != null) {
            disposableHandle.dispose();
        }
    }
}

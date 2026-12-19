package com.honeyspace.ui.honeypots.widgetlist.presentation;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.os.UserHandle;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.View;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LoggingConstants;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.AddWidgetMode;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.entity.PendingItem;
import com.honeyspace.ui.common.util.EditLockPopup;
import com.honeyspace.ui.common.widget.BaseData;
import com.honeyspace.ui.common.widget.ShortcutData;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.samsung.android.honeyboard.plugins.board.BoardRequestInfo;
import gi.k;
import hf.o;
import ie.a1;
import java.util.HashMap;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import mm.j;
import t9.i;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class ListExpandCell extends FrameLayout {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final /* synthetic */ int f7387k = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ListExpandCellPreview f7388e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public a f7389h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final j f7390i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final j f7391j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ListExpandCell(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f7390i = k.G(new a1(context, 5));
        this.f7391j = k.G(new a1(context, 6));
    }

    private final View getAddButtonView() {
        ef.a aVar;
        a aVar2 = this.f7389h;
        if (aVar2 == null || (aVar = (ef.a) DataBindingUtil.getBinding((View) aVar2.mo181invoke())) == null) {
            return null;
        }
        return aVar.f9714e;
    }

    private final CommonSettingsDataSource getCommonDataSource() {
        return (CommonSettingsDataSource) this.f7390i.getValue();
    }

    private final SALogging getSaLogging() {
        return (SALogging) this.f7391j.getValue();
    }

    public final void a(BaseData baseData, boolean z2) {
        ef.k kVar = (ef.k) DataBindingUtil.getBinding(this);
        if (kVar != null) {
            ListExpandCellPreview listExpandCellPreview = kVar.f9787k;
            k.l(listExpandCellPreview, "expandCellPreview");
            listExpandCellPreview.a(kVar, baseData, z2);
            gf.j jVar = listExpandCellPreview.f7394h;
            if (jVar != null) {
                ViewExtensionKt.removeFromParent(jVar);
            }
            listExpandCellPreview.f7394h = null;
            this.f7388e = listExpandCellPreview;
            WidgetListViewModel widgetListViewModel = kVar.f9790n;
            boolean z3 = false;
            if (widgetListViewModel != null) {
                if ((k.d(widgetListViewModel.f7433n, HomeScreen.CreateStackWidgetList.INSTANCE) || k.d(widgetListViewModel.f7433n, HomeScreen.EditStackWidgetList.INSTANCE)) ? false : true) {
                    z3 = true;
                }
            }
            if (z3) {
                setOnLongClickListener(new i(5, this, baseData));
            }
        }
    }

    public final void b() {
        BaseData baseData;
        setClickable(false);
        View addButtonView = getAddButtonView();
        if (addButtonView != null) {
            addButtonView.setClickable(false);
        }
        ef.k kVar = (ef.k) DataBindingUtil.getBinding(this);
        if (kVar != null) {
            if (e()) {
                EditLockPopup editLockPopup = EditLockPopup.INSTANCE;
                Context context = getContext();
                k.l(context, "context");
                EditLockPopup.createAndShow$default(editLockPopup, context, this, false, null, 12, null);
                WidgetListViewModel widgetListViewModel = kVar.f9790n;
                if (widgetListViewModel != null) {
                    widgetListViewModel.c();
                    return;
                }
                return;
            }
            WidgetListViewModel widgetListViewModel2 = kVar.f9790n;
            if (widgetListViewModel2 == null || (baseData = kVar.f9789m) == null) {
                return;
            }
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(widgetListViewModel2), null, null, new o(widgetListViewModel2, c(baseData), null), 3, null);
            HoneyState honeyState = widgetListViewModel2.f7433n;
            String packageName = baseData.getComponentName().getPackageName();
            k.l(packageName, "data.componentName.packageName");
            d(honeyState, packageName, true);
        }
    }

    public final PendingItem c(BaseData baseData) {
        int i6 = -1;
        ListExpandCellPreview listExpandCellPreview = this.f7388e;
        if (listExpandCellPreview == null) {
            k.Z(BoardRequestInfo.VALUE_BOARD_SEARCH_PREVIEW_TYPE_PREVIEW);
            throw null;
        }
        boolean z2 = listExpandCellPreview.f7396j;
        ComponentName componentName = baseData.getComponentName();
        ListExpandCellPreview listExpandCellPreview2 = this.f7388e;
        if (listExpandCellPreview2 == null) {
            k.Z(BoardRequestInfo.VALUE_BOARD_SEARCH_PREVIEW_TYPE_PREVIEW);
            throw null;
        }
        int spanX = listExpandCellPreview2.getSpanX();
        ListExpandCellPreview listExpandCellPreview3 = this.f7388e;
        if (listExpandCellPreview3 == null) {
            k.Z(BoardRequestInfo.VALUE_BOARD_SEARCH_PREVIEW_TYPE_PREVIEW);
            throw null;
        }
        int spanY = listExpandCellPreview3.getSpanY();
        UserHandle userHandle = baseData.getUserHandle();
        int i10 = 0;
        int i11 = 0;
        int i12 = 0;
        int i13 = 0;
        int i14 = 0;
        Intent intent = null;
        ShortcutData shortcutData = baseData instanceof ShortcutData ? (ShortcutData) baseData : null;
        return new PendingItem(i6, z2, componentName, spanX, spanY, userHandle, i10, i11, i12, i13, i14, intent, shortcutData != null ? shortcutData.getActivityInfo() : null, null, false, 28608, null);
    }

    public final void d(HoneyState honeyState, String str, boolean z2) {
        HashMap map = new HashMap();
        String str2 = LoggingConstants.VALUE_B;
        map.put("det", LoggingConstants.VALUE_B);
        map.put(SALogging.Constants.Detail.KEY_PACKAGE_NAME, str);
        if (!z2) {
            str2 = LoggingConstants.VALUE_A;
        }
        map.put(SALogging.Constants.Detail.KEY_METHOD, str2);
        SALogging saLogging = getSaLogging();
        Context context = getContext();
        k.l(context, "context");
        boolean z3 = honeyState instanceof AddWidgetMode;
        SALogging.insertEventLog$default(saLogging, context, z3 ? SALogging.Constants.Screen.WIDGET_FOLDER : SALogging.Constants.Screen.WIDGET_EXPANDED_LIST, z3 ? SALogging.Constants.Event.WIDGET_ADD : SALogging.Constants.Event.WIDGET_ADD_FROM_LIST, 0L, z2 ? "0" : "1", map, 8, null);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        Integer numValueOf = keyEvent != null ? Integer.valueOf(keyEvent.getKeyCode()) : null;
        if (numValueOf != null && numValueOf.intValue() == 66 && keyEvent.getAction() == 1) {
            a aVar = this.f7389h;
            if (aVar != null ? k.d(((View) aVar.mo181invoke()).getParent(), this) : false) {
                View addButtonView = getAddButtonView();
                if (addButtonView != null ? addButtonView.isClickable() : false) {
                    b();
                }
            }
        }
        return super.dispatchKeyEvent(keyEvent);
    }

    public final boolean e() {
        return getCommonDataSource().get(CommonSettingsDataSource.Constants.KEY_LOCK_SCREEN_LAYOUT);
    }

    @Override // android.view.View
    public final void onFinishInflate() {
        super.onFinishInflate();
        setOnClickListener(new gf.i(this, 0));
    }

    public final void setAddButtonSupplier(a aVar) {
        k.m(aVar, "addButtonSupplier");
        ViewExtensionKt.removeFromParent((View) aVar.mo181invoke());
        this.f7389h = aVar;
    }
}

package com.honeyspace.ui.common.data;

import android.os.UserHandle;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import gi.k;
import java.util.Arrays;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class WidgetListOption {
    private MutableSharedFlow<BaseItem> addItemToStackedWidget;
    private ComponentKey expandComponentKey;
    private final String filterPackage;
    private final int[] filterSpan;
    private final boolean loadSuggestion;
    private String searchModeText;
    private final int stackedWidgetId;
    private final HoneyState state;
    private final UserHandle userId;

    public WidgetListOption() {
        this(null, null, null, false, null, null, 0, null, null, 511, null);
    }

    public final String component1() {
        return this.filterPackage;
    }

    public final int[] component2() {
        return this.filterSpan;
    }

    public final HoneyState component3() {
        return this.state;
    }

    public final boolean component4() {
        return this.loadSuggestion;
    }

    public final UserHandle component5() {
        return this.userId;
    }

    public final MutableSharedFlow<BaseItem> component6() {
        return this.addItemToStackedWidget;
    }

    public final int component7() {
        return this.stackedWidgetId;
    }

    public final String component8() {
        return this.searchModeText;
    }

    public final ComponentKey component9() {
        return this.expandComponentKey;
    }

    public final WidgetListOption copy(String str, int[] iArr, HoneyState honeyState, boolean z2, UserHandle userHandle, MutableSharedFlow<BaseItem> mutableSharedFlow, int i6, String str2, ComponentKey componentKey) {
        k.m(honeyState, "state");
        return new WidgetListOption(str, iArr, honeyState, z2, userHandle, mutableSharedFlow, i6, str2, componentKey);
    }

    public boolean equals(Object obj) {
        return super.equals(obj);
    }

    public final MutableSharedFlow<BaseItem> getAddItemToStackedWidget() {
        return this.addItemToStackedWidget;
    }

    public final ComponentKey getExpandComponentKey() {
        return this.expandComponentKey;
    }

    public final String getFilterPackage() {
        return this.filterPackage;
    }

    public final int[] getFilterSpan() {
        return this.filterSpan;
    }

    public final boolean getLoadSuggestion() {
        return this.loadSuggestion;
    }

    public final String getSearchModeText() {
        return this.searchModeText;
    }

    public final int getStackedWidgetId() {
        return this.stackedWidgetId;
    }

    public final HoneyState getState() {
        return this.state;
    }

    public final UserHandle getUserId() {
        return this.userId;
    }

    public int hashCode() {
        String str = this.filterPackage;
        int iHashCode = (str != null ? str.hashCode() : 0) * 31;
        int[] iArr = this.filterSpan;
        return Boolean.hashCode(this.loadSuggestion) + ((this.state.hashCode() + ((iHashCode + (iArr != null ? Arrays.hashCode(iArr) : 0)) * 31)) * 31);
    }

    public final void setAddItemToStackedWidget(MutableSharedFlow<BaseItem> mutableSharedFlow) {
        this.addItemToStackedWidget = mutableSharedFlow;
    }

    public final void setExpandComponentKey(ComponentKey componentKey) {
        this.expandComponentKey = componentKey;
    }

    public final void setSearchModeText(String str) {
        this.searchModeText = str;
    }

    public String toString() {
        HoneyState honeyState = this.state;
        int[] iArr = this.filterSpan;
        Integer numValueOf = iArr != null ? Integer.valueOf(iArr[0]) : null;
        int[] iArr2 = this.filterSpan;
        return "option: " + honeyState + " " + numValueOf + " " + (iArr2 != null ? Integer.valueOf(iArr2[1]) : null) + " " + this.filterPackage + " " + this.searchModeText + " " + this.expandComponentKey;
    }

    public WidgetListOption(String str, int[] iArr, HoneyState honeyState, boolean z2, UserHandle userHandle, MutableSharedFlow<BaseItem> mutableSharedFlow, int i6, String str2, ComponentKey componentKey) {
        k.m(honeyState, "state");
        this.filterPackage = str;
        this.filterSpan = iArr;
        this.state = honeyState;
        this.loadSuggestion = z2;
        this.userId = userHandle;
        this.addItemToStackedWidget = mutableSharedFlow;
        this.stackedWidgetId = i6;
        this.searchModeText = str2;
        this.expandComponentKey = componentKey;
    }

    public /* synthetic */ WidgetListOption(String str, int[] iArr, HoneyState honeyState, boolean z2, UserHandle userHandle, MutableSharedFlow mutableSharedFlow, int i6, String str2, ComponentKey componentKey, int i10, f fVar) {
        this((i10 & 1) != 0 ? null : str, (i10 & 2) != 0 ? null : iArr, (i10 & 4) != 0 ? HomeScreen.WidgetList.INSTANCE : honeyState, (i10 & 8) != 0 ? true : z2, (i10 & 16) != 0 ? null : userHandle, (i10 & 32) != 0 ? null : mutableSharedFlow, (i10 & 64) != 0 ? -1 : i6, (i10 & 128) != 0 ? null : str2, (i10 & 256) != 0 ? null : componentKey);
    }
}

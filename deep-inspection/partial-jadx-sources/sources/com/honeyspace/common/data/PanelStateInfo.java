package com.honeyspace.common.data;

import android.view.View;
import com.honeyspace.sdk.HoneyType;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class PanelStateInfo {
    private final View anchorView;
    private final Object extra;
    private final HoneyType honeyType;
    private final PanelState state;

    public PanelStateInfo(HoneyType honeyType, View view, PanelState panelState, Object obj) {
        k.m(honeyType, "honeyType");
        k.m(panelState, "state");
        this.honeyType = honeyType;
        this.anchorView = view;
        this.state = panelState;
        this.extra = obj;
    }

    public static /* synthetic */ PanelStateInfo copy$default(PanelStateInfo panelStateInfo, HoneyType honeyType, View view, PanelState panelState, Object obj, int i6, Object obj2) {
        if ((i6 & 1) != 0) {
            honeyType = panelStateInfo.honeyType;
        }
        if ((i6 & 2) != 0) {
            view = panelStateInfo.anchorView;
        }
        if ((i6 & 4) != 0) {
            panelState = panelStateInfo.state;
        }
        if ((i6 & 8) != 0) {
            obj = panelStateInfo.extra;
        }
        return panelStateInfo.copy(honeyType, view, panelState, obj);
    }

    public final HoneyType component1() {
        return this.honeyType;
    }

    public final View component2() {
        return this.anchorView;
    }

    public final PanelState component3() {
        return this.state;
    }

    public final Object component4() {
        return this.extra;
    }

    public final PanelStateInfo copy(HoneyType honeyType, View view, PanelState panelState, Object obj) {
        k.m(honeyType, "honeyType");
        k.m(panelState, "state");
        return new PanelStateInfo(honeyType, view, panelState, obj);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof PanelStateInfo)) {
            return false;
        }
        PanelStateInfo panelStateInfo = (PanelStateInfo) obj;
        return this.honeyType == panelStateInfo.honeyType && k.d(this.anchorView, panelStateInfo.anchorView) && this.state == panelStateInfo.state && k.d(this.extra, panelStateInfo.extra);
    }

    public final View getAnchorView() {
        return this.anchorView;
    }

    public final Object getExtra() {
        return this.extra;
    }

    public final HoneyType getHoneyType() {
        return this.honeyType;
    }

    public final PanelState getState() {
        return this.state;
    }

    public int hashCode() {
        int iHashCode = this.honeyType.hashCode() * 31;
        View view = this.anchorView;
        int iHashCode2 = (this.state.hashCode() + ((iHashCode + (view == null ? 0 : view.hashCode())) * 31)) * 31;
        Object obj = this.extra;
        return iHashCode2 + (obj != null ? obj.hashCode() : 0);
    }

    public String toString() {
        return "PanelStateInfo(honeyType=" + this.honeyType + ", anchorView=" + this.anchorView + ", state=" + this.state + ", extra=" + this.extra + ")";
    }

    public /* synthetic */ PanelStateInfo(HoneyType honeyType, View view, PanelState panelState, Object obj, int i6, f fVar) {
        this(honeyType, view, panelState, (i6 & 8) != 0 ? null : obj);
    }
}

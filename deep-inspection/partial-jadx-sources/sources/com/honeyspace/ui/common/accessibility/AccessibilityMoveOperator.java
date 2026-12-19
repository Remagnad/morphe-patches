package com.honeyspace.ui.common.accessibility;

import android.content.Context;
import android.database.ContentObserver;
import android.graphics.Point;
import android.graphics.Rect;
import android.os.Handler;
import android.provider.Settings;
import android.view.View;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.iconview.IconView;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import y0.y0;

/* JADX INFO: loaded from: classes2.dex */
public abstract class AccessibilityMoveOperator implements LogTag {
    private final AccessibilityUtils accessibilityUtils;
    private final CellLayout cellLayout;
    private final Context context;
    public HoneyExploreByTouchHelper honeyExploreByTouchHelper;
    public View host;
    private final IconView iconView;
    private final ContentObserver observer;
    private final String tag;

    public AccessibilityMoveOperator(IconView iconView, AccessibilityUtils accessibilityUtils, CellLayout cellLayout) {
        k.m(iconView, "iconView");
        k.m(accessibilityUtils, "accessibilityUtils");
        k.m(cellLayout, "cellLayout");
        this.iconView = iconView;
        this.accessibilityUtils = accessibilityUtils;
        this.cellLayout = cellLayout;
        this.tag = "AccessibilityMoveOperator";
        Context context = cellLayout.getContext();
        k.l(context, "cellLayout.context");
        this.context = context;
        final Handler handler = new Handler(context.getMainLooper());
        this.observer = new ContentObserver(handler) { // from class: com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator$observer$1
            @Override // android.database.ContentObserver
            public void onChange(boolean z2) {
                if (this.this$0.getAccessibilityUtils().isMoveMode()) {
                    AccessibilityMoveOperator.endMoveItem$default(this.this$0, null, 1, null);
                }
            }
        };
    }

    public static /* synthetic */ void endMoveItem$default(AccessibilityMoveOperator accessibilityMoveOperator, CustomAction.EndReason endReason, int i6, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: endMoveItem");
        }
        if ((i6 & 1) != 0) {
            endReason = CustomAction.EndReason.ETC;
        }
        accessibilityMoveOperator.endMoveItem(endReason);
    }

    public static /* synthetic */ Object moveItem$suspendImpl(AccessibilityMoveOperator accessibilityMoveOperator, int i6, Continuation<? super n> continuation) {
        return n.f17980a;
    }

    public static /* synthetic */ Object shouldMakeVirtualView$suspendImpl(AccessibilityMoveOperator accessibilityMoveOperator, int i6, Continuation<? super Boolean> continuation) {
        return Boxing.boxBoolean(false);
    }

    public void endMoveItem(CustomAction.EndReason endReason) {
        k.m(endReason, "reason");
        if (this.host != null) {
            y0.j(getHost(), null);
            getHost().setOnHoverListener(null);
        }
        this.context.getContentResolver().unregisterContentObserver(this.observer);
    }

    public AccessibilityUtils getAccessibilityUtils() {
        return this.accessibilityUtils;
    }

    public final CellLayout getCellLayout() {
        return this.cellLayout;
    }

    public Rect getCellRect(int i6) {
        return new Rect();
    }

    public int getCellSize() {
        return -1;
    }

    public String getContentDescription(int i6) {
        return "";
    }

    public final Context getContext() {
        return this.context;
    }

    public final HoneyExploreByTouchHelper getHoneyExploreByTouchHelper() {
        HoneyExploreByTouchHelper honeyExploreByTouchHelper = this.honeyExploreByTouchHelper;
        if (honeyExploreByTouchHelper != null) {
            return honeyExploreByTouchHelper;
        }
        k.Z("honeyExploreByTouchHelper");
        throw null;
    }

    public final View getHost() {
        View view = this.host;
        if (view != null) {
            return view;
        }
        k.Z("host");
        throw null;
    }

    public IconView getIconView() {
        return this.iconView;
    }

    public CoroutineScope getScope() {
        return null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public Point getTouchOffset() {
        return new Point();
    }

    public Object moveItem(int i6, Continuation<? super n> continuation) {
        return moveItem$suspendImpl(this, i6, continuation);
    }

    public void sendMoveEvent(boolean z2) {
    }

    public final void setHoneyExploreByTouchHelper(HoneyExploreByTouchHelper honeyExploreByTouchHelper) {
        k.m(honeyExploreByTouchHelper, "<set-?>");
        this.honeyExploreByTouchHelper = honeyExploreByTouchHelper;
    }

    public final void setHost(View view) {
        k.m(view, "<set-?>");
        this.host = view;
    }

    public Object shouldMakeVirtualView(int i6, Continuation<? super Boolean> continuation) {
        return shouldMakeVirtualView$suspendImpl(this, i6, continuation);
    }

    public void startMoveItem() {
        if (this.host != null && this.honeyExploreByTouchHelper != null) {
            y0.j(getHost(), getHoneyExploreByTouchHelper());
            getHost().setOnHoverListener(getHoneyExploreByTouchHelper());
        }
        try {
            this.context.getContentResolver().registerContentObserver(Settings.Secure.getUriFor("enabled_accessibility_services"), false, this.observer);
        } catch (SecurityException unused) {
        }
    }
}

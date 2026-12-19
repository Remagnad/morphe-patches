package com.honeyspace.common.ui.window;

import android.content.Context;
import android.graphics.Point;
import android.support.v4.media.e;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import com.honeyspace.common.R;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public abstract class AlignedPanelWindow extends PanelWindow {
    private final Align align;
    private final View anchorView;
    private int positionX;
    private int positionY;
    protected Point windowPosition;
    private WindowPositionType windowPositionType;

    public enum Align {
        POINTER,
        POINTER_APP_ICON,
        CENTER_TOP,
        ABOVE_TASKBAR,
        DEFAULT_ON_POSITION,
        USER_DEFINE,
        USER_DEFINE_BOTTOM
    }

    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;
        public static final /* synthetic */ int[] $EnumSwitchMapping$1;

        static {
            int[] iArr = new int[Align.values().length];
            try {
                iArr[Align.USER_DEFINE_BOTTOM.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[Align.USER_DEFINE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[Align.CENTER_TOP.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[Align.ABOVE_TASKBAR.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr[Align.POINTER.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr[Align.POINTER_APP_ICON.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            $EnumSwitchMapping$0 = iArr;
            int[] iArr2 = new int[WindowPositionType.values().length];
            try {
                iArr2[WindowPositionType.LEFT_TOP.ordinal()] = 1;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                iArr2[WindowPositionType.LEFT_BOTTOM.ordinal()] = 2;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                iArr2[WindowPositionType.RIGHT_TOP.ordinal()] = 3;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                iArr2[WindowPositionType.RIGHT_BOTTOM.ordinal()] = 4;
            } catch (NoSuchFieldError unused10) {
            }
            $EnumSwitchMapping$1 = iArr2;
        }
    }

    public enum WindowPositionType {
        DEFAULT,
        LEFT_TOP,
        RIGHT_TOP,
        LEFT_BOTTOM,
        RIGHT_BOTTOM
    }

    public /* synthetic */ AlignedPanelWindow(Context context, View view, Align align, boolean z2, int i6, f fVar) {
        this(context, (i6 & 2) != 0 ? null : view, (i6 & 4) != 0 ? Align.POINTER : align, (i6 & 8) != 0 ? true : z2);
    }

    private final void adjustPositionInScreenBound(Point point) {
        int i6 = point.x;
        int i10 = point.y;
        getXMargin();
        int displayWidth = (getDisplayWidth() - getXMargin()) - getRootView().getMeasuredWidth();
        if (i6 > displayWidth) {
            i6 = displayWidth;
        }
        int yMargin = getYMargin();
        int displayHeight = (getDisplayHeight() - getYMargin()) - getRootView().getMeasuredHeight();
        if (i10 < yMargin) {
            i10 = yMargin;
        } else if (i10 > displayHeight) {
            i10 = displayHeight;
        }
        point.x = i6;
        point.y = i10;
    }

    private final int getAnimationFromWindowPosition() {
        int i6 = WhenMappings.$EnumSwitchMapping$1[this.windowPositionType.ordinal()];
        if (i6 == 1) {
            return R.style.LeftTopPanelAnimation;
        }
        if (i6 == 2) {
            return R.style.LeftBottomPanelAnimation;
        }
        if (i6 != 3) {
            return i6 != 4 ? R.style.DeskPanelWindowAnimation : R.style.RightBottomPanelAnimation;
        }
        return R.style.RightTopPanelAnimation;
    }

    private final boolean getLayoutRTL() {
        return getContext().getResources().getConfiguration().getLayoutDirection() == 1;
    }

    private final void resolveWindowPosition() {
        WindowPositionType windowPositionType;
        getRootView().measure(0, 0);
        Point point = new Point(0, 0);
        Align align = this.align;
        if (align == Align.DEFAULT_ON_POSITION) {
            align = this.positionY < getDisplayHeight() ? Align.POINTER_APP_ICON : Align.ABOVE_TASKBAR;
        }
        switch (WhenMappings.$EnumSwitchMapping$0[align.ordinal()]) {
            case 1:
                point.x = this.positionX;
                point.y = this.positionY;
                break;
            case 2:
                int[] iArr = new int[2];
                View anchorView = getAnchorView();
                if (anchorView == null) {
                    throw new IllegalStateException("Required value was null.".toString());
                }
                anchorView.getLocationOnScreen(iArr);
                point.x = (iArr[0] - getRootView().getMeasuredWidth()) - getXMargin();
                point.y = (iArr[1] - (getRootView().getMeasuredHeight() / 2)) - getYMargin();
                break;
                break;
            case 3:
                int[] iArr2 = new int[2];
                View anchorView2 = getAnchorView();
                if (anchorView2 == null) {
                    throw new IllegalStateException("Required value was null.".toString());
                }
                anchorView2.getLocationOnScreen(iArr2);
                int i6 = iArr2[0];
                View anchorView3 = getAnchorView();
                int width = ((anchorView3 != null ? anchorView3.getWidth() : 0) / 2) + i6;
                int i10 = iArr2[1];
                point.x = width - (getRootView().getMeasuredWidth() / 2);
                point.y = (i10 - getRootView().getMeasuredHeight()) - getYMargin();
                adjustPositionInScreenBound(point);
                int i11 = iArr2[0];
                int i12 = iArr2[1];
                View anchorView4 = getAnchorView();
                Integer numValueOf = anchorView4 != null ? Integer.valueOf(anchorView4.getWidth()) : null;
                int i13 = point.x;
                int i14 = point.y;
                StringBuilder sbS = e.s("PanelWindowPosition - ownerPosition(", i11, ", ", i12, " - anchorViewWidth(");
                sbS.append(numValueOf);
                sbS.append(") - position(");
                sbS.append(i13);
                sbS.append(", ");
                sbS.append(i14);
                sbS.append(")");
                Log.i("AlignedPanelWindow", sbS.toString());
                break;
                break;
            case 4:
                int[] iArr3 = new int[2];
                View anchorView5 = getAnchorView();
                if (anchorView5 == null) {
                    throw new IllegalStateException("Required value was null.".toString());
                }
                anchorView5.getLocationOnScreen(iArr3);
                int i15 = iArr3[0];
                View anchorView6 = getAnchorView();
                point.x = (((anchorView6 != null ? anchorView6.getWidth() : 0) / 2) + i15) - (getRootView().getMeasuredWidth() / 2);
                point.y = (getDisplayHeight() - getRootView().getMeasuredHeight()) - getYMargin();
                adjustPositionInScreenBound(point);
                break;
                break;
            case 5:
            case 6:
                int i16 = this.positionX;
                int i17 = this.positionY;
                int measuredWidth = i16 - getRootView().getMeasuredWidth();
                int measuredHeight = i17 - getRootView().getMeasuredHeight();
                if (getLayoutRTL() ? measuredWidth >= getXMargin() : getRootView().getMeasuredWidth() + i16 > getDisplayWidth() - getXMargin()) {
                    i16 = measuredWidth;
                }
                point.x = i16;
                if (getRootView().getMeasuredHeight() + i17 > getDisplayHeight() - getYMargin() || align == Align.POINTER_APP_ICON) {
                    i17 = measuredHeight;
                }
                point.y = i17;
                if (point.x == measuredWidth) {
                    windowPositionType = i17 == measuredHeight ? WindowPositionType.LEFT_TOP : WindowPositionType.LEFT_BOTTOM;
                } else {
                    windowPositionType = i17 == measuredHeight ? WindowPositionType.RIGHT_TOP : WindowPositionType.RIGHT_BOTTOM;
                }
                this.windowPositionType = windowPositionType;
                break;
        }
        setWindowPosition(point);
    }

    public View getAnchorView() {
        return this.anchorView;
    }

    public final int getDisplayHeight() {
        return getContext().getResources().getDisplayMetrics().heightPixels;
    }

    public final int getDisplayWidth() {
        return getContext().getResources().getDisplayMetrics().widthPixels;
    }

    @Override // com.honeyspace.common.ui.window.PanelWindow
    public WindowManager.LayoutParams getLayoutParams() {
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(-2, -2, PanelWindow.DEFAULT_TYPE, PanelWindow.DEFAULT_FLAG, -3);
        layoutParams.gravity = WhenMappings.$EnumSwitchMapping$0[this.align.ordinal()] == 1 ? 83 : 51;
        resolveWindowPosition();
        layoutParams.x = getWindowPosition().x;
        layoutParams.y = getWindowPosition().y;
        layoutParams.setFitInsetsIgnoringVisibility(true);
        layoutParams.windowAnimations = getAnimationFromWindowPosition();
        return layoutParams;
    }

    @Override // com.honeyspace.common.ui.window.PanelWindow
    public Point getWindowPosition() {
        Point point = this.windowPosition;
        if (point != null) {
            return point;
        }
        k.Z("windowPosition");
        throw null;
    }

    public int getXMargin() {
        return getContext().getResources().getDimensionPixelSize(R.dimen.arranged_panel_window_x_margin);
    }

    public int getYMargin() {
        return getContext().getResources().getDimensionPixelSize(R.dimen.arranged_panel_window_y_margin);
    }

    @Override // com.honeyspace.common.ui.window.PanelWindow
    public void onCreate(ViewGroup viewGroup) {
        k.m(viewGroup, "root");
        super.onCreate(viewGroup);
    }

    public final void setPosition(int i6, int i10) {
        this.positionX = i6;
        this.positionY = i10;
    }

    @Override // com.honeyspace.common.ui.window.PanelWindow
    public void setWindowPosition(Point point) {
        k.m(point, "<set-?>");
        this.windowPosition = point;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AlignedPanelWindow(Context context, View view, Align align, boolean z2) {
        super(context, 0, 0, 0, false, false, null, z2, 126, null);
        k.m(context, "context");
        k.m(align, "align");
        this.anchorView = view;
        this.align = align;
        this.windowPositionType = WindowPositionType.DEFAULT;
    }
}

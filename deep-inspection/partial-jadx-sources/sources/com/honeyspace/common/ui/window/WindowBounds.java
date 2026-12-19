package com.honeyspace.common.ui.window;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Insets;
import android.graphics.Point;
import android.graphics.Rect;
import android.view.DisplayCutout;
import android.view.WindowInsets;
import android.view.WindowManager;
import com.android.systemui.flags.FlagManager;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.common.R;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.transition.data.AppTransitionParams;
import dagger.hilt.EntryPoints;
import dn.n;
import gi.k;
import i4.e;
import java.lang.reflect.InvocationTargetException;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: loaded from: classes.dex */
public final class WindowBounds implements LogTag {
    public static final Companion Companion = new Companion(null);
    private static final String IMMERSIVE_NAVIGATION = "immersive.navigation=*";
    private static final String LAUNCHER_CONTEXT = "com.sec.android.app.launcher.Launcher";
    private static final String LAUNCHER_PACKAGE = "com.sec.android.app.launcher";
    private Point baseScreenSize;
    private final Rect bounds;
    private final Rect cutout;
    private Insets gestureActionInsets;
    private Insets gestureInsets;
    private int height;
    private boolean immersiveNavigationEnabled;
    private Insets insets;
    private Insets insetsIgnoreCutout;
    private String name;
    private NavigationMode navigationMode;
    private CoroutineScope scope;
    private Point screenSizeInGesture;
    private Point screenSizeIncludeCutout;
    private Insets systemInsets;
    private final String tag;
    private int width;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[NavigationMode.values().length];
            try {
                iArr[NavigationMode.SIDE_BOTTOM_GESTURE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[NavigationMode.BOTTOM_GESTURE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[NavigationMode.HARD_KEY.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    public WindowBounds() {
        this(null, null, 0, 0, null, null, null, null, null, null, null, null, null, 8191, null);
    }

    private final Rect getAppBound(Configuration configuration) throws IllegalAccessException, InvocationTargetException {
        Object objInvoke = Class.forName("android.app.WindowConfiguration").getMethod("getAppBounds", new Class[0]).invoke(Configuration.class.getField("windowConfiguration").get(configuration), new Object[0]);
        return objInvoke != null ? (Rect) objInvoke : new Rect();
    }

    private final int getBottomInsetForNavigationMode(Context context, int i6) {
        int i10 = WhenMappings.$EnumSwitchMapping$0[this.navigationMode.ordinal()];
        if (i10 == 1) {
            return context.getResources().getDimensionPixelSize(R.dimen.side_bottom_gesture_height);
        }
        if (i10 != 2) {
            return i10 != 3 ? i6 : context.getResources().getDimensionPixelSize(R.dimen.bottom_hard_key_height);
        }
        Rune.Companion companion = Rune.Companion;
        if (companion.getSUPPORT_TABLET_TYPE()) {
            return context.getResources().getDimensionPixelSize(R.dimen.side_bottom_gesture_height);
        }
        if (companion.getSUPPORT_FOLDABLE_COVER_HOME() && ContextExtensionKt.isMainDisplay(context)) {
            return context.getResources().getDimensionPixelSize(R.dimen.side_bottom_gesture_height);
        }
        return context.getResources().getDimensionPixelSize(R.dimen.bottom_gesture_height);
    }

    private final Rect getBound(Configuration configuration) throws IllegalAccessException, InvocationTargetException {
        Object objInvoke = Class.forName("android.app.WindowConfiguration").getMethod("getBounds", new Class[0]).invoke(Configuration.class.getField("windowConfiguration").get(configuration), new Object[0]);
        return objInvoke != null ? (Rect) objInvoke : new Rect();
    }

    private final GlobalSettingsDataSource getGlobalSettingsDataSource(Context context) {
        return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getGlobalSettingsDataSource();
    }

    private final Insets getInsetsForImmersiveSetting(WindowInsets windowInsets, int i6) {
        if (this.immersiveNavigationEnabled) {
            Insets insets = windowInsets.getInsets(i6);
            k.l(insets, "getInsets(typeMask)");
            return insets;
        }
        Insets insetsIgnoringVisibility = windowInsets.getInsetsIgnoringVisibility(i6);
        k.l(insetsIgnoringVisibility, "getInsetsIgnoringVisibility(typeMask)");
        return insetsIgnoringVisibility;
    }

    private final String getPolicyControlSetting(Context context) {
        String str = (String) getGlobalSettingsDataSource(context).get(GlobalSettingKeys.INSTANCE.getPOLICY_CONTROL()).getValue();
        return str == null ? "" : str;
    }

    private final WindowInsets getWindowInsetsFromWM(Context context) {
        Object systemService = context.getSystemService("window");
        k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
        WindowInsets windowInsets = ((WindowManager) systemService).getCurrentWindowMetrics().getWindowInsets();
        k.l(windowInsets, "getSystemService(Context…indowMetrics.windowInsets");
        return windowInsets;
    }

    private final boolean isForceImmersiveNavBarEnabled(Context context) {
        String policyControlSetting = getPolicyControlSetting(context);
        return n.h0(policyControlSetting, IMMERSIVE_NAVIGATION, false) && !n.h0(policyControlSetting, "com.sec.android.app.launcher", false);
    }

    public static /* synthetic */ boolean needToUpdate$default(WindowBounds windowBounds, Context context, WindowInsets windowInsets, int i6, Insets insets, String str, int i10, Object obj) {
        if ((i10 & 16) != 0) {
            str = "needToUpdate";
        }
        return windowBounds.needToUpdate(context, windowInsets, i6, insets, str);
    }

    private final void printUpdateLog(Context context, StackTraceElement stackTraceElement) {
        StringBuilder sbM = e.m("update window bounds, name = ", this.name, ", context = ", context.getClass().getName(), ", call from {");
        sbM.append(stackTraceElement);
        sbM.append("}\n");
        sbM.append(this);
        String string = sbM.toString();
        if (k.d(this.name, LAUNCHER_CONTEXT)) {
            LogTagBuildersKt.infoToFile$default(this, context, this.scope, string, null, 8, null);
        } else {
            LogTagBuildersKt.info(this, string);
        }
    }

    private final void setInsetAndCutout(Context context, WindowInsets windowInsets) throws IllegalAccessException, InvocationTargetException {
        mm.n nVar;
        this.bounds.set(getBound(context.getResources().getConfiguration()));
        Insets insetsForImmersiveSetting = getInsetsForImmersiveSetting(windowInsets, WindowInsets.Type.systemBars());
        this.systemInsets = insetsForImmersiveSetting;
        Insets insetsOf = Insets.of(insetsForImmersiveSetting.left, insetsForImmersiveSetting.top, insetsForImmersiveSetting.right, getBottomInsetForNavigationMode(context, insetsForImmersiveSetting.bottom));
        k.l(insetsOf, "windowInsets.getInsetsFo…(c, it.bottom))\n        }");
        this.insets = insetsOf;
        Insets mandatorySystemGestureInsets = windowInsets.getMandatorySystemGestureInsets();
        k.l(mandatorySystemGestureInsets, "windowInsets.mandatorySystemGestureInsets");
        this.gestureInsets = mandatorySystemGestureInsets;
        Insets insetsIgnoringVisibility = windowInsets.getInsetsIgnoringVisibility(WindowInsets.Type.systemGestures());
        k.l(insetsIgnoringVisibility, "windowInsets.getInsetsIg…ystemGestures()\n        )");
        this.gestureActionInsets = insetsIgnoringVisibility;
        this.insetsIgnoreCutout = getInsetsForImmersiveSetting(windowInsets, WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
        DisplayCutout displayCutout = windowInsets.getDisplayCutout();
        if (displayCutout != null) {
            this.cutout.set(displayCutout.getSafeInsetLeft(), displayCutout.getSafeInsetTop(), displayCutout.getSafeInsetRight(), displayCutout.getSafeInsetBottom());
            nVar = mm.n.f17980a;
        } else {
            nVar = null;
        }
        if (nVar == null) {
            this.cutout.setEmpty();
        }
        LogTagBuildersKt.info(this, "setInsetAndCutout, Bounds=" + getBound(context.getResources().getConfiguration()) + ", AppBounds=" + getAppBound(context.getResources().getConfiguration()));
    }

    private final void setSize() {
        int iWidth = this.bounds.width();
        Insets insets = this.insets;
        int i6 = (iWidth - insets.left) - insets.right;
        Rect rect = this.cutout;
        this.baseScreenSize = new Point((i6 - rect.left) - rect.right, this.bounds.height() - this.insets.bottom);
        int iWidth2 = this.bounds.width();
        Insets insets2 = this.insets;
        this.screenSizeIncludeCutout = new Point((iWidth2 - insets2.left) - insets2.right, this.bounds.height() - this.insets.bottom);
        int iWidth3 = this.bounds.width();
        Insets insets3 = this.gestureInsets;
        int i10 = (iWidth3 - insets3.left) - insets3.right;
        Rect rect2 = this.cutout;
        this.screenSizeInGesture = new Point((i10 - rect2.left) - rect2.right, this.bounds.height() - this.gestureInsets.bottom);
        this.height = this.bounds.height();
        this.width = this.bounds.width();
    }

    private final void updateData(Context context, WindowInsets windowInsets) throws IllegalAccessException, InvocationTargetException {
        updateNavigationMode(context);
        updateImmersiveNavigationSetting(context);
        setInsetAndCutout(context, windowInsets);
        setSize();
    }

    private final boolean updateImmersiveNavigationSetting(Context context) {
        boolean zIsForceImmersiveNavBarEnabled = isForceImmersiveNavBarEnabled(context);
        this.immersiveNavigationEnabled = zIsForceImmersiveNavBarEnabled;
        LogTagBuildersKt.info(this, "immersiveNavigation? " + zIsForceImmersiveNavBarEnabled);
        return zIsForceImmersiveNavBarEnabled;
    }

    private final void updateNavigationMode(Context context) {
        NavigationMode navigationMode;
        GlobalSettingsDataSource globalSettingsDataSource = getGlobalSettingsDataSource(context);
        GlobalSettingKeys globalSettingKeys = GlobalSettingKeys.INSTANCE;
        Integer num = (Integer) globalSettingsDataSource.get(globalSettingKeys.getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()).getValue();
        boolean z2 = false;
        boolean z3 = num != null && num.intValue() == 0;
        Integer num2 = (Integer) globalSettingsDataSource.get(globalSettingKeys.getNAVIGATION_BAR_GESTURE_TYPE()).getValue();
        if (num2 != null && num2.intValue() == 1) {
            z2 = true;
        }
        if (z3) {
            navigationMode = Rune.Companion.getHARD_KEY_MODEL() ? NavigationMode.HARD_KEY : NavigationMode.BUTTON;
        } else {
            navigationMode = z2 ? NavigationMode.SIDE_BOTTOM_GESTURE : NavigationMode.BOTTOM_GESTURE;
        }
        this.navigationMode = navigationMode;
        LogTagBuildersKt.info(this, "updateNavigationMode? " + navigationMode);
    }

    public final String component1() {
        return this.name;
    }

    public final Insets component10() {
        return this.insetsIgnoreCutout;
    }

    public final Point component11() {
        return this.baseScreenSize;
    }

    public final Point component12() {
        return this.screenSizeInGesture;
    }

    public final Point component13() {
        return this.screenSizeIncludeCutout;
    }

    public final Rect component2() {
        return this.cutout;
    }

    public final int component3() {
        return this.height;
    }

    public final int component4() {
        return this.width;
    }

    public final Rect component5() {
        return this.bounds;
    }

    public final Insets component6() {
        return this.insets;
    }

    public final Insets component7() {
        return this.systemInsets;
    }

    public final Insets component8() {
        return this.gestureInsets;
    }

    public final Insets component9() {
        return this.gestureActionInsets;
    }

    public final WindowBounds copy(String str, Rect rect, int i6, int i10, Rect rect2, Insets insets, Insets insets2, Insets insets3, Insets insets4, Insets insets5, Point point, Point point2, Point point3) {
        k.m(str, FlagManager.EXTRA_NAME);
        k.m(rect, "cutout");
        k.m(rect2, "bounds");
        k.m(insets, "insets");
        k.m(insets2, "systemInsets");
        k.m(insets3, "gestureInsets");
        k.m(insets4, "gestureActionInsets");
        k.m(insets5, "insetsIgnoreCutout");
        k.m(point, "baseScreenSize");
        k.m(point2, "screenSizeInGesture");
        k.m(point3, "screenSizeIncludeCutout");
        return new WindowBounds(str, rect, i6, i10, rect2, insets, insets2, insets3, insets4, insets5, point, point2, point3);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof WindowBounds)) {
            return false;
        }
        WindowBounds windowBounds = (WindowBounds) obj;
        return k.d(this.name, windowBounds.name) && k.d(this.cutout, windowBounds.cutout) && this.height == windowBounds.height && this.width == windowBounds.width && k.d(this.bounds, windowBounds.bounds) && k.d(this.insets, windowBounds.insets) && k.d(this.systemInsets, windowBounds.systemInsets) && k.d(this.gestureInsets, windowBounds.gestureInsets) && k.d(this.gestureActionInsets, windowBounds.gestureActionInsets) && k.d(this.insetsIgnoreCutout, windowBounds.insetsIgnoreCutout) && k.d(this.baseScreenSize, windowBounds.baseScreenSize) && k.d(this.screenSizeInGesture, windowBounds.screenSizeInGesture) && k.d(this.screenSizeIncludeCutout, windowBounds.screenSizeIncludeCutout);
    }

    public final Point getBaseScreenSize() {
        return this.baseScreenSize;
    }

    public final Rect getBounds() {
        return this.bounds;
    }

    public final Rect getCutout() {
        return this.cutout;
    }

    public final Insets getGestureActionInsets() {
        return this.gestureActionInsets;
    }

    public final Insets getGestureInsets() {
        return this.gestureInsets;
    }

    public final int getHeight() {
        return this.height;
    }

    public final Insets getInsets() {
        return this.insets;
    }

    public final Insets getInsetsIgnoreCutout() {
        return this.insetsIgnoreCutout;
    }

    public final String getName() {
        return this.name;
    }

    public final Point getScreenSizeInGesture() {
        return this.screenSizeInGesture;
    }

    public final Point getScreenSizeIncludeCutout() {
        return this.screenSizeIncludeCutout;
    }

    public final Insets getSystemInsets() {
        return this.systemInsets;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final int getWidth() {
        return this.width;
    }

    public final boolean hasDifferentBounds(Configuration configuration) {
        k.m(configuration, "opposite");
        return !k.d(this.bounds, getBound(configuration));
    }

    public int hashCode() {
        return this.screenSizeIncludeCutout.hashCode() + ((this.screenSizeInGesture.hashCode() + ((this.baseScreenSize.hashCode() + ((this.insetsIgnoreCutout.hashCode() + ((this.gestureActionInsets.hashCode() + ((this.gestureInsets.hashCode() + ((this.systemInsets.hashCode() + ((this.insets.hashCode() + ((this.bounds.hashCode() + e.e(this.width, e.e(this.height, (this.cutout.hashCode() + (this.name.hashCode() * 31)) * 31, 31), 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31);
    }

    public final boolean isLandscape() {
        Point point = this.baseScreenSize;
        return point.x > point.y;
    }

    public final boolean isNavigationButtonMode() {
        return this.navigationMode == NavigationMode.BUTTON;
    }

    public final boolean needToUpdate(Context context, WindowInsets windowInsets, int i6, Insets insets, String str) {
        k.m(context, "c");
        k.m(windowInsets, "opposite");
        k.m(insets, "current");
        k.m(str, "msg");
        updateImmersiveNavigationSetting(context);
        Insets insetsForImmersiveSetting = getInsetsForImmersiveSetting(windowInsets, i6);
        Insets insetsOf = Insets.of(insetsForImmersiveSetting.left, insetsForImmersiveSetting.top, insetsForImmersiveSetting.right, getBottomInsetForNavigationMode(context, insetsForImmersiveSetting.bottom));
        LogTagBuildersKt.info(this, str + ", " + insets + " -> " + insetsOf);
        return !k.d(insetsOf, insets);
    }

    public final void setBaseScreenSize(Point point) {
        k.m(point, "<set-?>");
        this.baseScreenSize = point;
    }

    public final void setGestureActionInsets(Insets insets) {
        k.m(insets, "<set-?>");
        this.gestureActionInsets = insets;
    }

    public final void setGestureInsets(Insets insets) {
        k.m(insets, "<set-?>");
        this.gestureInsets = insets;
    }

    public final void setHeight(int i6) {
        this.height = i6;
    }

    public final void setInsets(Insets insets) {
        k.m(insets, "<set-?>");
        this.insets = insets;
    }

    public final void setInsetsIgnoreCutout(Insets insets) {
        k.m(insets, "<set-?>");
        this.insetsIgnoreCutout = insets;
    }

    public final void setName(String str) {
        k.m(str, "<set-?>");
        this.name = str;
    }

    public final void setScreenSizeInGesture(Point point) {
        k.m(point, "<set-?>");
        this.screenSizeInGesture = point;
    }

    public final void setScreenSizeIncludeCutout(Point point) {
        k.m(point, "<set-?>");
        this.screenSizeIncludeCutout = point;
    }

    public final void setSystemInsets(Insets insets) {
        k.m(insets, "<set-?>");
        this.systemInsets = insets;
    }

    public final void setWidth(int i6) {
        this.width = i6;
    }

    public final boolean supportTouchDownInGestureActionArea(Context context) {
        k.m(context, "c");
        if (this.navigationMode != NavigationMode.BOTTOM_GESTURE) {
            return false;
        }
        Rune.Companion companion = Rune.Companion;
        if (companion.getSUPPORT_TABLET_TYPE()) {
            return false;
        }
        if (companion.getSUPPORT_FOLDABLE_COVER_HOME() && ContextExtensionKt.isMainDisplay(context)) {
            return false;
        }
        return isLandscape();
    }

    public String toString() {
        int i6 = this.width;
        int i10 = this.height;
        Rect rect = this.bounds;
        Insets insets = this.insets;
        Insets insets2 = this.systemInsets;
        Rect rect2 = this.cutout;
        Insets insets3 = this.gestureInsets;
        Insets insets4 = this.gestureActionInsets;
        Insets insets5 = this.insetsIgnoreCutout;
        Point point = this.baseScreenSize;
        Point point2 = this.screenSizeInGesture;
        Point point3 = this.screenSizeIncludeCutout;
        StringBuilder sbS = android.support.v4.media.e.s("WindowBounds width=", i6, " height=", i10, ", bounds=");
        sbS.append(rect);
        sbS.append(" insets=");
        sbS.append(insets);
        sbS.append(", systemInsets=");
        sbS.append(insets2);
        sbS.append("cutout=");
        sbS.append(rect2);
        sbS.append(", gestureInsets=");
        sbS.append(insets3);
        sbS.append(", gestureActionInsets=");
        sbS.append(insets4);
        sbS.append(", insetsIgnoreCutout=");
        sbS.append(insets5);
        sbS.append(", baseScreenSize=");
        sbS.append(point);
        sbS.append("screenSizeInGesture=");
        sbS.append(point2);
        sbS.append(", screenSizeIncludeCutout: ");
        sbS.append(point3);
        return sbS.toString();
    }

    public final void update(Context context) {
        k.m(context, "c");
        updateData(context, getWindowInsetsFromWM(context));
        StackTraceElement stackTraceElement = new Throwable().getStackTrace()[1];
        k.l(stackTraceElement, "Throwable().stackTrace[1]");
        printUpdateLog(context, stackTraceElement);
    }

    public WindowBounds(String str, Rect rect, int i6, int i10, Rect rect2, Insets insets, Insets insets2, Insets insets3, Insets insets4, Insets insets5, Point point, Point point2, Point point3) {
        k.m(str, FlagManager.EXTRA_NAME);
        k.m(rect, "cutout");
        k.m(rect2, "bounds");
        k.m(insets, "insets");
        k.m(insets2, "systemInsets");
        k.m(insets3, "gestureInsets");
        k.m(insets4, "gestureActionInsets");
        k.m(insets5, "insetsIgnoreCutout");
        k.m(point, "baseScreenSize");
        k.m(point2, "screenSizeInGesture");
        k.m(point3, "screenSizeIncludeCutout");
        this.name = str;
        this.cutout = rect;
        this.height = i6;
        this.width = i10;
        this.bounds = rect2;
        this.insets = insets;
        this.systemInsets = insets2;
        this.gestureInsets = insets3;
        this.gestureActionInsets = insets4;
        this.insetsIgnoreCutout = insets5;
        this.baseScreenSize = point;
        this.screenSizeInGesture = point2;
        this.screenSizeIncludeCutout = point3;
        this.tag = "WindowBounds";
        this.navigationMode = NavigationMode.BUTTON;
        this.scope = CoroutineScopeKt.CoroutineScope(Dispatchers.getIO());
    }

    public final Insets getInsetsIgnoreCutout(Context context) {
        k.m(context, "context");
        return getInsetsForImmersiveSetting(getWindowInsetsFromWM(context), WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
    }

    public final void update(Context context, WindowInsets windowInsets) throws IllegalAccessException, InvocationTargetException {
        k.m(context, "c");
        k.m(windowInsets, "targetInsets");
        updateData(context, windowInsets);
        StackTraceElement stackTraceElement = new Throwable().getStackTrace()[1];
        k.l(stackTraceElement, "Throwable().stackTrace[1]");
        printUpdateLog(context, stackTraceElement);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public /* synthetic */ WindowBounds(String str, Rect rect, int i6, int i10, Rect rect2, Insets insets, Insets insets2, Insets insets3, Insets insets4, Insets insets5, Point point, Point point2, Point point3, int i11, f fVar) {
        Insets insetsOf;
        Insets insetsOf2;
        Insets insetsOf3;
        Insets insetsOf4;
        Insets insetsOf5;
        String str2 = (i11 & 1) != 0 ? "" : str;
        Rect rect3 = (i11 & 2) != 0 ? new Rect() : rect;
        int i12 = (i11 & 4) != 0 ? 1 : i6;
        int i13 = (i11 & 8) == 0 ? i10 : 1;
        Rect rect4 = (i11 & 16) != 0 ? new Rect() : rect2;
        if ((i11 & 32) != 0) {
            insetsOf = Insets.of(0, 0, 0, 0);
            k.l(insetsOf, "of(0, 0, 0, 0)");
        } else {
            insetsOf = insets;
        }
        if ((i11 & 64) != 0) {
            insetsOf2 = Insets.of(0, 0, 0, 0);
            k.l(insetsOf2, "of(0, 0, 0, 0)");
        } else {
            insetsOf2 = insets2;
        }
        if ((i11 & 128) != 0) {
            insetsOf3 = Insets.of(0, 0, 0, 0);
            k.l(insetsOf3, "of(0, 0, 0, 0)");
        } else {
            insetsOf3 = insets3;
        }
        if ((i11 & 256) != 0) {
            insetsOf4 = Insets.of(0, 0, 0, 0);
            k.l(insetsOf4, "of(0, 0, 0, 0)");
        } else {
            insetsOf4 = insets4;
        }
        if ((i11 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0) {
            insetsOf5 = Insets.of(0, 0, 0, 0);
            k.l(insetsOf5, "of(0, 0, 0, 0)");
        } else {
            insetsOf5 = insets5;
        }
        this(str2, rect3, i12, i13, rect4, insetsOf, insetsOf2, insetsOf3, insetsOf4, insetsOf5, (i11 & 1024) != 0 ? new Point() : point, (i11 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? new Point() : point2, (i11 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? new Point() : point3);
    }
}

package hi;

import android.app.Activity;
import android.app.ActivityManager;
import android.app.ActivityOptions;
import android.app.KeyguardManager;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.SemStatusBarManager;
import android.content.ActivityNotFoundException;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.pm.ActivityInfo;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Insets;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.hardware.display.DisplayManager;
import android.hardware.display.SemWifiDisplayStatus;
import android.icu.text.SimpleDateFormat;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Debug;
import android.os.SemSystemProperties;
import android.os.UserHandle;
import android.os.VibrationAttributes;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.Display;
import android.view.HapticFeedbackConstants;
import android.view.SemBlurInfo;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.WindowManager;
import android.view.accessibility.AccessibilityManager;
import android.view.inputmethod.InputMethodManager;
import android.widget.AdapterView;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.RemoteViews;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.widget.b3;
import androidx.window.extensions.WindowExtensions;
import androidx.window.extensions.WindowExtensionsProvider;
import androidx.window.extensions.embedding.ActivityEmbeddingComponent;
import bk.b;
import com.android.systemui.shared.launcher.ContextUtils;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.omc.OpenMarketCustomizationOperator;
import com.honeyspace.common.utils.KeyguardManagerHelper;
import com.honeyspace.common.utils.SemWrapper;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.iconview.LiveIconSupplier;
import com.honeyspace.ui.common.widget.WidgetSearchProvider;
import com.honeyspace.ui.honeypots.tasklist.presentation.DigitalWellBeing;
import com.samsung.android.app.SemDualAppManager;
import com.samsung.android.cocktailbar.Cocktail;
import com.samsung.android.cocktailbar.CocktailBarManager;
import com.samsung.android.cocktailbar.CocktailInfo;
import com.samsung.android.cocktailbar.SemCocktailBarManager;
import com.samsung.android.emergencymode.SemEmergencyManager;
import com.samsung.android.feature.SemCscFeature;
import com.samsung.android.feature.SemFloatingFeature;
import com.samsung.android.graphics.SemGfxImageFilter;
import com.samsung.android.knox.SemPersonaManager;
import com.samsung.android.util.SemLog;
import com.samsung.android.view.SemWindowManager;
import com.sec.android.app.launcher.R;
import f.u0;
import fc.h;
import gi.k;
import hj.z;
import hk.f;
import hk.j;
import hk.w;
import hk.y;
import i4.e;
import java.io.File;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.time.Duration;
import java.util.ArrayList;
import java.util.Date;
import java.util.Iterator;
import java.util.List;
import k9.c;
import n0.g;
import y3.d;
import y3.i;
import y3.o;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static String f13675a = "";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static int f13676b = -1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static boolean f13677c = false;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static boolean f13678d = false;

    public static void A(Context context, WindowManager.LayoutParams layoutParams, Window window) {
        int iMax = -1;
        layoutParams.width = -1;
        if (xj.a.f25723i && !y.j(context)) {
            DisplayMetrics displayMetricsJ = J(context);
            iMax = Math.max(y.e(context) + j.a(f.b().a()) + 200, Math.max(displayMetricsJ.heightPixels, displayMetricsJ.widthPixels));
        }
        layoutParams.height = iMax;
        layoutParams.x = 0;
        layoutParams.y = 0;
        layoutParams.flags = (layoutParams.flags & (-9)) | AppTransitionParams.TransitionParams.FLAG_WIDGET_BACKGROUND;
        layoutParams.semAddPrivateFlags(64);
        layoutParams.semAddExtensionFlags(zn.a.D().f11238h);
        layoutParams.dimAmount = 0.0f;
        KeyguardManager keyguardManager = (KeyguardManager) context.getSystemService("keyguard");
        if (keyguardManager != null && keyguardManager.semIsKeyguardShowingAndNotOccluded() && keyguardManager.isKeyguardLocked()) {
            l(window, false);
        } else {
            l(window, true);
        }
    }

    public static void A0(int i6, ComponentName componentName, boolean z2) {
        SemWindowManager.getInstance().requestSystemKeyEvent(i6, componentName, z2);
    }

    public static WindowManager.LayoutParams B(Context context, String str) {
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(zn.a.D().f11237e, -2122316544, -3);
        layoutParams.setTitle(context.getPackageName() + "/" + str);
        layoutParams.width = context.getResources().getDimensionPixelSize(R.dimen.window_width_on_trigger);
        layoutParams.height = y.n(f.b().a(), c.M(context));
        layoutParams.y = context.getResources().getDimensionPixelSize(R.dimen.trigger_margin_top);
        layoutParams.gravity = 53;
        layoutParams.layoutInDisplayCutoutMode = 1;
        if (!y.h(context.getResources())) {
            layoutParams.flags |= AppTransitionParams.TransitionParams.FLAG_ALPHA;
        }
        layoutParams.semAddPrivateFlags(16);
        layoutParams.semAddExtensionFlags(AppTransitionParams.TransitionParams.FLAG_WIDGET_BACKGROUND);
        layoutParams.softInputMode = 48;
        layoutParams.flags |= 8;
        return layoutParams;
    }

    public static void B0(WindowManager.LayoutParams layoutParams, int i6) {
        layoutParams.semAddExtensionFlags(i6);
    }

    public static int C(Context context, int i6, int i10) {
        Insets insets = ((WindowManager) context.getSystemService("window")).getCurrentWindowMetrics().getWindowInsets().getInsets(i6);
        if (1 == i10) {
            return insets.left;
        }
        if (2 == i10) {
            return insets.top;
        }
        if (3 == i10) {
            return insets.right;
        }
        if (4 == i10) {
            return insets.bottom;
        }
        return 0;
    }

    public static boolean C0(Configuration configuration) {
        return configuration.semButtonShapeEnabled == 1;
    }

    public static CocktailBarManager D(Context context) {
        return CocktailBarManager.getInstance(context.getApplicationContext());
    }

    public static int D0(Configuration configuration) {
        if (configuration != null) {
            return configuration.semDisplayDeviceType;
        }
        return 0;
    }

    public static SemCocktailBarManager E(Context context) {
        return SemCocktailBarManager.getInstance(context.getApplicationContext());
    }

    public static void E0(InputMethodManager inputMethodManager) {
        if (inputMethodManager != null) {
            inputMethodManager.semForceHideSoftInput();
        }
    }

    public static int F() {
        return SemFloatingFeature.getInstance().getInt("SEC_FLOATING_FEATURE_FRAMEWORK_CONFIG_FRAME_SPLIT_COUNT");
    }

    public static int F0() {
        return ActivityManager.semGetCurrentUser();
    }

    public static int G() {
        return UserHandle.semGetMyUserId();
    }

    public static int G0() {
        return ActivityManager.semGetCurrentUser();
    }

    public static String H(Cocktail cocktail) {
        ComponentName provider;
        if (cocktail == null || (provider = cocktail.getProvider()) == null) {
            return null;
        }
        return provider.getClassName();
    }

    public static int H0(UserHandle userHandle) {
        k.m(userHandle, "user");
        return userHandle.semGetIdentifier();
    }

    public static String I(CocktailInfo cocktailInfo) {
        String packageName = cocktailInfo.getClassInfo() != null ? cocktailInfo.getClassInfo().getPackageName() : null;
        if (packageName != null) {
            return packageName;
        }
        Bundle contentInfo = cocktailInfo.getContentInfo();
        if (contentInfo == null) {
            return null;
        }
        return contentInfo.getString(OpenMarketCustomizationOperator.OMC_COLS_PACKAGE);
    }

    public static int I0() {
        return UserHandle.semGetMyUserId();
    }

    public static DisplayMetrics J(Context context) {
        DisplayMetrics displayMetrics = new DisplayMetrics();
        ((WindowManager) context.getSystemService("window")).getDefaultDisplay().getRealMetrics(displayMetrics);
        return displayMetrics;
    }

    public static int J0() {
        return UserHandle.semGetMyUserId();
    }

    public static ComponentName K(Context context, int i6) {
        ActivityManager.RunningTaskInfo next;
        try {
            List<ActivityManager.RunningTaskInfo> runningTasks = ((ActivityManager) context.getSystemService("activity")).getRunningTasks(i6);
            if (runningTasks != null && !runningTasks.isEmpty()) {
                Iterator<ActivityManager.RunningTaskInfo> it = runningTasks.iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (next.semIsFreeform());
                if (next == null) {
                    Log.i("Edge.ActivityUtils", "getResumeComponentName : mResumeComponentName is null");
                    return null;
                }
                ComponentName componentName = next.topActivity;
                Log.i("Edge.ActivityUtils", "getResumeComponentName : " + componentName.toString());
                return componentName;
            }
            Log.i("Edge.ActivityUtils", "getResumeComponentName : ActivityManager.taskList = " + runningTasks);
            return null;
        } catch (RuntimeException e3) {
            Log.e("Edge.ActivityUtils", e3.getMessage(), e3);
            return null;
        }
    }

    public static char[] K0(TextPaint textPaint, String str, char[] cArr) {
        return TextUtils.semGetPrefixCharForSpan(textPaint, str, cArr);
    }

    public static String L() {
        return SemSystemProperties.getSalesCode();
    }

    public static int L0(Vibrator vibrator) {
        return vibrator.semGetSupportedVibrationType();
    }

    public static Intent M(Context context, String str) {
        Intent intent = new Intent();
        intent.setData(Uri.parse(String.format("samsungapps://ProductDetail/%s/?source=%s", str, context.getResources().getString(R.string.edge_panel_app_title))));
        intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "cover");
        intent.addFlags(335544352);
        return intent;
    }

    public static int M0(int i6) {
        return UserHandle.semGetUserId(i6);
    }

    public static int N() {
        return Build.VERSION.SEM_PLATFORM_INT;
    }

    public static boolean N0(KeyguardManager keyguardManager) {
        return keyguardManager.semIsKeyguardShowingAndNotOccluded();
    }

    public static int O() {
        return Build.VERSION.SEM_PLATFORM_INT;
    }

    public static boolean O0() {
        return Debug.semIsProductDev();
    }

    public static int P() {
        try {
            return Build.VERSION.SEM_PLATFORM_INT;
        } catch (Throwable th2) {
            Log.d("DeviceUtils", "Fail to get sem version: " + th2);
            return -1;
        }
    }

    public static boolean P0() {
        return Debug.semIsProductDev();
    }

    public static SharedPreferences.Editor Q(Context context) {
        return context.getSharedPreferences("dump_shared_pref", 0).edit();
    }

    public static boolean Q0(AccessibilityManager accessibilityManager) {
        if (accessibilityManager != null) {
            return accessibilityManager.semIsScreenReaderEnabled();
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:34:0x0070  */
    public static float R(Context context) {
        float dimensionPixelSize;
        boolean z2 = context.getResources().getConfiguration().orientation == 2;
        if (!xj.a.f25724j) {
            return -1.0f;
        }
        boolean z3 = xj.a.f25729o;
        if (z3 && y.j(context)) {
            return -1.0f;
        }
        int i6 = context.getResources().getConfiguration().screenWidthDp;
        if (z3) {
            if (!(i6 >= 589 && i6 <= 959) || (!z2 && y.j(context))) {
                dimensionPixelSize = 0.0f;
            } else {
                dimensionPixelSize = 0.07f;
            }
        } else if (z2) {
            if (i6 >= 589 && i6 <= 959) {
                dimensionPixelSize = 0.07f;
            } else {
                DisplayMetrics displayMetrics = Resources.getSystem().getDisplayMetrics();
                dimensionPixelSize = ((displayMetrics.widthPixels - context.getResources().getDimensionPixelSize(R.dimen.setting_list_land_width)) / displayMetrics.widthPixels) * 0.5f;
            }
        } else {
            dimensionPixelSize = 0.07f;
        }
        if (dimensionPixelSize < 0.0f) {
            return 0.0f;
        }
        return dimensionPixelSize;
    }

    public static List R0(PackageManager packageManager, Intent intent, int i6) {
        List listSemQueryIntentActivitiesAsUser = packageManager.semQueryIntentActivitiesAsUser(intent, 786560, i6);
        k.l(listSemQueryIntentActivitiesAsUser, "packageManager.semQueryI…er(intent, flags, userId)");
        return listSemQueryIntentActivitiesAsUser;
    }

    public static String S() {
        SemCscFeature semCscFeature = SemCscFeature.getInstance();
        if (semCscFeature != null) {
            return semCscFeature.getString("CscFeature_Framework_ConfigDefaultCocktailPanels");
        }
        return null;
    }

    public static void S0(Context context, BroadcastReceiver broadcastReceiver, UserHandle userHandle, IntentFilter intentFilter) {
        context.semRegisterReceiverAsUser(broadcastReceiver, userHandle, intentFilter, null, null);
    }

    public static String T(String str) {
        String string = SemFloatingFeature.getInstance().getString(str);
        if (string == null || string.length() == 0) {
            string = LiveIconSupplier.Type.PACKAGE_CLOCK;
        }
        k.l(string, "res");
        return string;
    }

    public static void T0(View view, d dVar) {
        if (view == null) {
            return;
        }
        if (dVar == null) {
            view.semSetBlurInfo(null);
        } else {
            view.semSetBlurInfo(((SemBlurInfo.Builder) dVar.f25921a).build());
        }
    }

    public static String U() {
        SemCscFeature semCscFeature = SemCscFeature.getInstance();
        return semCscFeature != null ? semCscFeature.getString("CscFeature_LockScreen_ConfigCarrierSecurityPolicy", "") : "";
    }

    public static void U0(TextView textView, boolean z2) {
        if (textView != null) {
            textView.semSetButtonShapeEnabled(z2);
        }
    }

    public static String V(String str) {
        SemFloatingFeature semFloatingFeature = SemFloatingFeature.getInstance();
        if (semFloatingFeature != null) {
            return semFloatingFeature.getString(str);
        }
        return null;
    }

    public static void V0(View view, SemGfxImageFilter semGfxImageFilter) {
        if (view != null) {
            view.semSetGfxImageFilter(semGfxImageFilter);
        }
    }

    public static int W(Context context) {
        if (f13676b == -1) {
            f13676b = L0((Vibrator) context.getSystemService("vibrator"));
        }
        return f13676b;
    }

    public static void W0(ListView listView) {
        if (listView != null) {
            listView.semSetGoToTopEnabled(true, 0);
        }
    }

    public static void X(WindowManager.LayoutParams layoutParams, int i6, int i10, int i11, int i12) {
        layoutParams.width = i6;
        layoutParams.height = i10;
        layoutParams.x = 0;
        layoutParams.y = i11;
        layoutParams.flags = (layoutParams.flags | 8) & (-131073);
        layoutParams.semSetEnterDimDuration(0L);
        layoutParams.semAddPrivateFlags(64);
        zn.a.D().b(layoutParams, zn.a.D().a(layoutParams) | zn.a.D().f11239i);
        layoutParams.dimAmount = 0.0f;
        layoutParams.screenOrientation = -1;
        if (i12 == 0) {
            layoutParams.gravity = 51;
        } else {
            layoutParams.gravity = 53;
        }
    }

    public static void X0(int i6, View view) {
        if (view != null) {
            view.semSetHoverPopupType(i6);
        }
    }

    public static int Y(int i6) {
        return UserHandle.semGetUserId(i6);
    }

    public static void Y0(View view, int i6) {
        if (view != null) {
            view.semSetRoundedCornerColor(15, i6);
        }
    }

    public static boolean Z(View view) {
        if (!(view instanceof ViewGroup)) {
            return false;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        int childCount = viewGroup.getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt = viewGroup.getChildAt(i6);
            if (childAt != null) {
                if (childAt instanceof AdapterView) {
                    return true;
                }
                if ((childAt instanceof ViewGroup) && Z(childAt)) {
                    return true;
                }
            }
        }
        return false;
    }

    public static void Z0(View view) {
        if (view != null) {
            view.semSetRoundedCorners(15);
        }
    }

    public static void a(View view, int i6, String str) {
        boolean z2;
        if (str != null) {
            Intent intentAddFlags = new Intent("android.settings.action.APP_USAGE_SETTINGS").putExtra("android.intent.extra.PACKAGE_NAME", str).addFlags(268468224);
            k.l(intentAddFlags, "Intent(Settings.ACTION_A…FLAG_ACTIVITY_CLEAR_TASK)");
            try {
                if (!SemPersonaManager.isKnoxId(i6)) {
                    if (i6 != 0 && !SemWrapper.INSTANCE.isDualAppId(i6)) {
                        UserHandleWrapper userHandleWrapper = UserHandleWrapper.INSTANCE;
                        z2 = i6 == userHandleWrapper.getIdentifier(userHandleWrapper.getUserHandle(i6));
                    }
                }
                if (z2) {
                    ContextUtils.startActivityAsUser(view.getContext(), intentAddFlags, null, UserHandleWrapper.INSTANCE.getUserHandle(i6));
                } else {
                    view.getContext().startActivity(intentAddFlags);
                }
            } catch (ActivityNotFoundException unused) {
                Log.e("DigitalWellBeing", "Fail to open app usage settings for task ".concat(str));
            }
        }
    }

    public static void a0(Activity activity) {
        float fR = R(activity);
        if (fR >= 0.0f) {
            LinearLayout linearLayout = (LinearLayout) activity.findViewById(R.id.content_start_pane);
            LinearLayout linearLayout2 = (LinearLayout) activity.findViewById(R.id.content_end_pane);
            LinearLayout linearLayout3 = (LinearLayout) activity.findViewById(R.id.activity_container);
            LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) linearLayout.getLayoutParams();
            LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) linearLayout2.getLayoutParams();
            layoutParams.weight = fR;
            layoutParams2.weight = fR;
            linearLayout.setLayoutParams(layoutParams);
            linearLayout2.setLayoutParams(layoutParams2);
            LinearLayout.LayoutParams layoutParams3 = (LinearLayout.LayoutParams) linearLayout3.getLayoutParams();
            layoutParams3.weight = 1.0f - (fR * 2.0f);
            linearLayout3.setLayoutParams(layoutParams3);
        }
    }

    public static void a1(NotificationManager notificationManager, ArrayList arrayList) {
        notificationManager.semUpdateNotificationChannels(arrayList);
    }

    public static final boolean b(EditText editText) {
        Object systemService = editText.getContext().getSystemService("input_method");
        k.k(systemService, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager");
        return ((InputMethodManager) systemService).semIsInputMethodShown();
    }

    public static boolean b0(Context context) {
        if (W(context) > 1) {
            return true;
        }
        return xj.a.f25736v && W(context) == 1;
    }

    public static void b1(Context context) {
        int[] cocktailIds = SemCocktailBarManager.getInstance(context).getCocktailIds(new ComponentName(context, "com.samsung.app.honeyspace.edge.appsedge.ui.panel.AppsEdgePanelProvider"));
        k.l(cocktailIds, "getInstance(context).get…VIDER_CLS_NAME)\n        )");
        Bundle bundle = new Bundle();
        bundle.putString("action_apps_key", "com.samsung.android.app.appsedge.action.panel.start_multi_window_guide_view");
        if (!(!(cocktailIds.length == 0)) || cocktailIds[0] == 0) {
            return;
        }
        SemCocktailBarManager.getInstance(context).updateCocktail(cocktailIds[0], 1, 1, z.class, bundle, (RemoteViews) null);
    }

    public static final void c(EditText editText) {
        Object systemService = editText.getContext().getSystemService("input_method");
        k.k(systemService, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager");
        InputMethodManager inputMethodManager = (InputMethodManager) systemService;
        if (inputMethodManager.semIsInputMethodShown()) {
            inputMethodManager.semMinimizeSoftInput(editText.getWindowToken(), 22);
        }
    }

    public static boolean c0() {
        return SemSystemProperties.getBoolean("persist.sys.knox.device_owner", false);
    }

    /* JADX WARN: Code duplicated, block: B:74:0x0137  */
    public static boolean c1(PendingIntent pendingIntent, Context context, Intent intent) {
        boolean z2;
        ComponentName component;
        boolean z3;
        int i6 = 0;
        if (zn.a.f26465q == null) {
            zn.a.f26465q = new b(i6);
        }
        b bVar = zn.a.f26465q;
        Object objInvokeStaticMethod = bVar.invokeStaticMethod("getDefault");
        if (objInvokeStaticMethod != null) {
            if (((bk.a) bVar.f3877h) == null) {
                bVar.f3877h = new bk.a();
            }
            ((bk.a) bVar.f3877h).invokeNormalMethod(objInvokeStaticMethod, "resumeAppSwitches");
        }
        if (pendingIntent == null) {
            Log.i("Edge.LaunchUtils", "pendingIntent is null");
            throw new IllegalArgumentException("pendingIntent is null");
        }
        bk.a aVarZ = zn.a.z();
        Intent intentB = aVarZ.b(pendingIntent);
        Object objInvokeNormalMethod = aVarZ.invokeNormalMethod(pendingIntent, "isActivity");
        boolean z9 = objInvokeNormalMethod != null && ((Boolean) objInvokeNormalMethod).booleanValue();
        if (!z9) {
            Log.i("Edge.LaunchUtils", "PendinIntent : " + pendingIntent + " intent : " + intentB + " fillIntent : " + intent);
            String packageName = context.getPackageName();
            Iterator it = w.f13917a.iterator();
            while (true) {
                if (!it.hasNext()) {
                    z3 = false;
                    break;
                }
                if (TextUtils.equals((String) it.next(), packageName)) {
                    boolean z10 = intentB != null && intentB.getBooleanExtra("isActivity", false);
                    boolean z11 = intent != null && intent.getBooleanExtra("isActivity", false);
                    Log.i("Edge.PanelAllowList", "Is activity " + z10 + " " + z11);
                    if (z10 || z11) {
                        Log.i("Edge.PanelAllowList", "LaunchAsActivity");
                        z3 = true;
                        break;
                    }
                }
            }
            if (z3) {
                z9 = true;
            }
        }
        if (!z9) {
            return false;
        }
        if (((KeyguardManager) context.getSystemService("keyguard")).isKeyguardLocked()) {
            w0(pendingIntent, context, intent);
            return true;
        }
        Intent intentB2 = zn.a.z().b(pendingIntent);
        if (intentB2 == null ? false : intentB2.getBooleanExtra("launch_pair_app", false)) {
            k9.a.n0(100);
        } else {
            k9.a.m(100);
            if (intentB2 == null || (component = intentB2.getComponent()) == null) {
                z2 = false;
            } else {
                String packageName2 = component.getPackageName();
                String className = component.getClassName();
                if ((WidgetSearchProvider.LAUNCHER_PACKAGE.equals(packageName2) && "com.samsung.app.honeyspace.edge.appsedge.app.AppsEdgeSettings".equals(className)) || ("com.samsung.android.app.taskedge".equals(packageName2) && "com.samsung.android.app.taskedge.settings.TaskEdgeSettings".equals(className))) {
                    z2 = true;
                } else {
                    z2 = false;
                }
            }
            if (z2) {
                j.f13896i = true;
            }
        }
        return false;
    }

    public static final void d(EditText editText) {
        WindowInsetsController windowInsetsController;
        editText.requestFocus();
        Object systemService = editText.getContext().getSystemService("input_method");
        k.k(systemService, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager");
        InputMethodManager inputMethodManager = (InputMethodManager) systemService;
        if (inputMethodManager.semIsInputMethodShown()) {
            return;
        }
        boolean zShowSoftInput = inputMethodManager.showSoftInput(editText, 1);
        e.t("isShowing : ", zShowSoftInput, "SipController");
        if (zShowSoftInput || (windowInsetsController = editText.getWindowInsetsController()) == null) {
            return;
        }
        windowInsetsController.show(8);
    }

    public static boolean d0() {
        try {
            ClassLoader classLoader = i.class.getClassLoader();
            if (classLoader != null) {
                u0 u0Var = new u0(classLoader);
                WindowExtensions windowExtensions = WindowExtensionsProvider.getWindowExtensions();
                k.l(windowExtensions, "getWindowExtensions()");
                if (new o(classLoader, u0Var, windowExtensions).b() != null) {
                    return true;
                }
            }
        } catch (NoClassDefFoundError unused) {
            Log.d("EmbeddingCompat", "Embedding extension version not found");
        } catch (UnsupportedOperationException unused2) {
            Log.d("EmbeddingCompat", "Stub Extension");
        }
        return false;
    }

    public static void d1(Activity activity) {
        if (!xj.a.f25723i || y.j(activity.getBaseContext())) {
            activity.setRequestedOrientation(1);
        } else {
            activity.setRequestedOrientation(2);
        }
    }

    public static sh.c e(Context context, sh.c cVar) {
        if ("robolectric".equals(Build.FINGERPRINT)) {
            return cVar;
        }
        cVar.c().a(context.getResources().getConfiguration().semDesktopModeEnabled == 1);
        return cVar;
    }

    public static boolean e0(Context context) {
        return SemEmergencyManager.isEmergencyMode(context);
    }

    public static void e1(FrameLayout frameLayout) {
        int i6;
        k.m(frameLayout, "view");
        if (ki.d.f16558g) {
            i6 = 1;
        } else {
            i6 = ki.d.f16559h ? 2 : 3;
        }
        int iG = b3.g(i6);
        if (iG == 0) {
            frameLayout.semSetBlurInfo(new SemBlurInfo.Builder(0).setColorCurvePreset(16).build());
            return;
        }
        if (iG != 1) {
            return;
        }
        Context context = frameLayout.getContext();
        k.l(context, "context");
        Object systemService = frameLayout.getContext().getSystemService("window");
        k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
        int rotation = ((WindowManager) systemService).getDefaultDisplay().getRotation();
        Object systemService2 = context.getSystemService("window");
        k.k(systemService2, "null cannot be cast to non-null type android.view.WindowManager");
        int displayId = ((WindowManager) systemService2).getDefaultDisplay().getDisplayId();
        Point point = new Point();
        Object objA = new mi.b(0).a(context);
        k.k(objA, "null cannot be cast to non-null type android.view.Display");
        ((Display) objA).getRealSize(point);
        frameLayout.semSetBlurInfo(new SemBlurInfo.Builder(1).setBitmap(new mi.b(5).b(SemWindowManager.getInstance(), displayId, KeyguardManagerHelper.INSTANCE.isKeyguardLocked(context) ? 2226 : 2000, new Rect(), point.x, point.y, rotation)).build());
        frameLayout.setBackgroundColor(frameLayout.getContext().getColor(R.color.all_apps_dim_color));
        SemGfxImageFilter semGfxImageFilter = new SemGfxImageFilter();
        semGfxImageFilter.setBlurRadius(200.0f);
        frameLayout.semSetGfxImageFilter(semGfxImageFilter);
    }

    public static void f(Context context, Window window) {
        if (context == null || window == null || !(context instanceof Activity)) {
            return;
        }
        Activity activity = (Activity) context;
        Configuration configuration = context.getResources().getConfiguration();
        WindowManager.LayoutParams attributes = window.getAttributes();
        if (activity.isInMultiWindowMode() || configuration.smallestScreenWidthDp >= 420 || configuration.orientation != 2) {
            attributes.flags &= -1025;
        } else {
            attributes.flags |= 1024;
        }
        attributes.semAddExtensionFlags(1);
        window.setAttributes(attributes);
    }

    public static boolean f0(Context context) {
        return (xj.a.f25725k || xj.a.f25729o) && y.j(context) && r0(context) && !l0(context);
    }

    public static final void f1(DigitalWellBeing digitalWellBeing, Duration duration) {
        k.m(digitalWellBeing, "digitalWellBeing");
        if (duration == null || k.d(duration, Duration.ZERO)) {
            digitalWellBeing.setVisibility(8);
            return;
        }
        if (digitalWellBeing.getAlpha() > 0.01f && digitalWellBeing.getVisibility() != 0) {
            digitalWellBeing.setVisibility(0);
        } else {
            if (digitalWellBeing.getAlpha() >= 0.01f || digitalWellBeing.getVisibility() == 8) {
                return;
            }
            digitalWellBeing.setVisibility(8);
        }
    }

    public static final void g(LinearLayout linearLayout, float f10) {
        k.m(linearLayout, "view");
        SemBlurInfo.Builder builder = new SemBlurInfo.Builder(0);
        builder.setRadius(150);
        builder.setBackgroundCornerRadius(f10).setBackgroundColor(g.b(linearLayout.getContext(), R.color.blur_bg_color));
        SemBlurInfo semBlurInfoBuild = builder.build();
        k.l(semBlurInfoBuild, "builder.build()");
        linearLayout.semSetBlurInfo(semBlurInfoBuild);
    }

    public static boolean g0(Context context) {
        Cursor cursorQuery = context.getContentResolver().query(Uri.parse("content://com.sec.knox.provider2/KioskMode"), null, "isEdgeAllowed", new String[]{"false"}, null);
        if (cursorQuery == null) {
            if (cursorQuery != null) {
                cursorQuery.close();
            }
            return true;
        }
        try {
            cursorQuery.moveToFirst();
            boolean zEquals = cursorQuery.getString(cursorQuery.getColumnIndex("isEdgeAllowed")).equals(ParserConstants.VALUE_TRUE);
            cursorQuery.close();
            return zEquals;
        } catch (Throwable th2) {
            try {
                cursorQuery.close();
            } catch (Throwable th3) {
                th2.addSuppressed(th3);
            }
            throw th2;
        }
    }

    public static void g1(Context context) {
        try {
            int[] enabledCocktailIds = D(context).getEnabledCocktailIds();
            StringBuilder sb2 = new StringBuilder("setDumpLoadDefaultPanelHistory  reason : 2 enabled size : ");
            sb2.append(enabledCocktailIds != null ? Integer.valueOf(enabledCocktailIds.length) : "null");
            Log.i("DUMP", sb2.toString());
            StringBuilder sb3 = new StringBuilder();
            String string = context.getSharedPreferences("dump_shared_pref", 0).getString("default_panel_load", "");
            if (string.length() > 500) {
                string = string.substring(300);
            }
            sb3.append(string);
            sb3.append("\n\nSet Default Panel - ");
            sb3.append(new SimpleDateFormat("MM-dd HH:mm:ss.SSS").format(new Date()));
            sb3.append("\nreason : ");
            sb3.append(2);
            if (enabledCocktailIds != null) {
                sb3.append("\nEnabled ids: ");
                for (int i6 : enabledCocktailIds) {
                    sb3.append(i6);
                    sb3.append(" , ");
                }
            }
            sb3.append("\n -- enabled app str : ");
            sb3.append(zn.a.v(context));
            SharedPreferences.Editor editorQ = Q(context);
            editorQ.putString("default_panel_load", sb3.toString());
            editorQ.apply();
        } catch (RuntimeException e3) {
            Log.e("Edge.DumpHelper", e3.getMessage(), e3);
        }
    }

    public static void h(String str, String str2) {
        try {
            SemLog.d("SamSearch_".concat(str), str2);
        } catch (Exception unused) {
        }
    }

    public static boolean h0(Context context, ComponentName componentName) {
        String className;
        ActivityInfo activityInfo;
        String str;
        if (f13675a.isEmpty()) {
            Intent intent = new Intent("android.intent.action.MAIN");
            intent.addCategory("android.intent.category.HOME");
            ResolveInfo resolveInfoResolveActivity = context.getPackageManager().resolveActivity(intent, AppTransitionParams.TransitionParams.FLAG_WIDGET);
            if (resolveInfoResolveActivity != null && (activityInfo = resolveInfoResolveActivity.activityInfo) != null && (str = activityInfo.packageName) != null) {
                f13675a = str;
            }
        }
        String packageName = f13675a;
        if (componentName != null) {
            packageName = componentName.getPackageName();
            className = componentName.getClassName();
        } else {
            className = null;
        }
        Log.i("Edge.ActivityUtils", "HomePackage : " + f13675a + ", resumePackageName : " + packageName);
        return TextUtils.equals(f13675a, packageName) && !"com.sec.android.app.launcher.search.SearchActivity".equals(className);
    }

    public static void h1(Context context, Window window, boolean z2) {
        int i6;
        if (window == null) {
            return;
        }
        int systemUiVisibility = window.getDecorView().getSystemUiVisibility();
        window.setNavigationBarContrastEnforced(false);
        window.setNavigationBarColor(0);
        if (z2) {
            i6 = systemUiVisibility | 1536;
            if (!y.l(context)) {
                i6 |= 16;
            }
        } else {
            int i10 = systemUiVisibility & (-1537);
            i6 = f13678d ? i10 | 16 : i10 & (-17);
        }
        window.getDecorView().setSystemUiVisibility(i6);
    }

    public static void i(String str, Exception exc) {
        try {
            SemLog.e("SamSearch_SamsungSearchProvider", str, exc);
        } catch (Exception unused) {
        }
    }

    public static boolean i0(String str) {
        Iterator it = uh.a.P(LiveIconSupplier.Type.PACKAGE_CALENDAR, "com.android.calendar", T("SEC_FLOATING_FEATURE_CLOCK_CONFIG_PACKAGE_NAME"), T("CscFeature_Clock_ConfigReplacePackage")).iterator();
        while (it.hasNext()) {
            if (k.d((String) it.next(), str)) {
                Log.d("LiveIconManager", "LiveIcon package found:".concat(str));
                return true;
            }
        }
        return false;
    }

    public static void i1(Context context) {
        SharedPreferences.Editor editorQ = Q(context);
        editorQ.putString("handler_size", "\n\nHandler size - " + new SimpleDateFormat("MM-dd HH:mm:ss.SSS").format(new Date()) + "\nsp : " + c.N(context) + ", dp : " + c.I(context) + ", lp : " + c.K(context) + ", cp : " + c.M(context) + ", actual height : " + y.d(context, 1) + ParserConstants.NEW_LINE);
        editorQ.apply();
    }

    public static ActivityEmbeddingComponent j() {
        if (!d0()) {
            return k();
        }
        ClassLoader classLoader = i.class.getClassLoader();
        if (classLoader != null) {
            u0 u0Var = new u0(classLoader);
            WindowExtensions windowExtensions = WindowExtensionsProvider.getWindowExtensions();
            k.l(windowExtensions, "getWindowExtensions()");
            ActivityEmbeddingComponent activityEmbeddingComponentB = new o(classLoader, u0Var, windowExtensions).b();
            if (activityEmbeddingComponentB != null) {
                return activityEmbeddingComponentB;
            }
        }
        return k();
    }

    public static boolean j0() {
        int iSemGetCurrentUser = ActivityManager.semGetCurrentUser();
        Log.i("Edge.Utils", "isCurrentUser current = " + iSemGetCurrentUser + ", ownerId = 0");
        return iSemGetCurrentUser == 0;
    }

    public static void j1(Context context, ViewGroup viewGroup) {
        if (viewGroup != null && xj.a.f25724j) {
            int iR = (int) (R(context) * Resources.getSystem().getDisplayMetrics().widthPixels);
            viewGroup.setPadding(iR, 0, iR, 0);
        }
    }

    public static ActivityEmbeddingComponent k() {
        Object objNewProxyInstance = Proxy.newProxyInstance(i.class.getClassLoader(), new Class[]{ActivityEmbeddingComponent.class}, new InvocationHandler() { // from class: y3.g
            @Override // java.lang.reflect.InvocationHandler
            public final Object invoke(Object obj, Method method, Object[] objArr) {
                return mm.n.f17980a;
            }
        });
        k.k(objNewProxyInstance, "null cannot be cast to non-null type androidx.window.extensions.embedding.ActivityEmbeddingComponent");
        return (ActivityEmbeddingComponent) objNewProxyInstance;
    }

    public static boolean k0(Context context) {
        return ((SemStatusBarManager) context.getSystemService("sem_statusbar")).isPanelExpanded();
    }

    public static final ItemData k1(fc.i iVar, int i6, int i10) {
        ItemData itemData;
        ItemData itemData2;
        k.m(iVar, "<this>");
        int id2 = i6;
        if (id2 == -1) {
            id2 = iVar.b().getId();
        }
        int i11 = id2;
        if (iVar instanceof fc.c) {
            fc.c cVar = (fc.c) iVar;
            itemData = new ItemData(i11, ItemType.APP, null, null, cVar.e().getComponent().getComponentName().flattenToShortString(), 0, null, null, null, 0, 0, cVar.e().getComponent().getUserId(), 0, null, 0, 0, iVar.c(), null, 0, 0, null, i10, 0.0f, 0.0f, 0.0f, null, 0, 132052972, null);
        } else {
            if (iVar instanceof fc.f) {
                ItemType itemType = ItemType.FOLDER;
                int iC = iVar.c();
                fc.f fVar = (fc.f) iVar;
                String strValueOf = String.valueOf(fVar.e().getLabel().getValue());
                Integer value = fVar.e().getColor().getValue();
                if (value == null) {
                    value = -1;
                }
                itemData2 = new ItemData(i11, itemType, strValueOf, null, null, 0, null, null, null, fVar.e().getOptions(), value.intValue(), fVar.e().getProfileId(), 0, null, 0, 0, iC, null, 0, 0, null, i10, 0.0f, 0.0f, 0.0f, null, 0, 132051448, null);
            } else if (iVar instanceof h) {
                ItemType itemType2 = ItemType.SHORTCUT;
                h hVar = (h) iVar;
                Drawable value2 = hVar.e().getIcon().getValue();
                itemData2 = new ItemData(i11, itemType2, String.valueOf(hVar.e().getLabel().getValue()), hVar.e().toString(), null, 0, value2 != null ? k9.a.v0(value2, 0, 0, 7) : null, null, null, 0, 0, hVar.e().getUser().semGetIdentifier(), 0, null, 0, 0, iVar.c(), null, 0, 0, null, i10, 0.0f, 0.0f, 0.0f, null, 0, 132052912, null);
            } else if (iVar instanceof fc.e) {
                ItemType itemType3 = ItemType.DEEP_SHORTCUT;
                fc.e eVar = (fc.e) iVar;
                String string = eVar.e().toString();
                Drawable value3 = eVar.e().getIcon().getValue();
                itemData = new ItemData(i11, itemType3, String.valueOf(eVar.e().getLabel().getValue()), string, null, 0, value3 != null ? k9.a.v0(value3, 0, 0, 7) : null, null, null, 0, 0, eVar.e().getUser().semGetIdentifier(), 0, null, 0, 0, iVar.c(), null, 0, 0, null, i10, 0.0f, 0.0f, 0.0f, null, 0, 132052912, null);
            } else if (iVar instanceof fc.d) {
                itemData = null;
            } else {
                if (!(iVar instanceof fc.g)) {
                    throw new androidx.fragment.app.y();
                }
                itemData = new ItemData(i11, ItemType.PAIR_APPS, null, ((fc.g) iVar).e().toString(), null, 0, null, null, null, 0, 0, 0, 0, null, 0, 0, iVar.c(), null, 0, 0, null, i10, 0.0f, 0.0f, 0.0f, null, 0, 132055028, null);
            }
            itemData = itemData2;
        }
        LogTagBuildersKt.engDebug("HotseatItemToItemData", "===\nHotseatItem: " + iVar + "\nItemData: " + itemData);
        return itemData;
    }

    public static void l(Window window, boolean z2) {
        WindowInsetsController windowInsetsController = window.getDecorView().getWindowInsetsController();
        if (z2) {
            windowInsetsController.show(WindowInsets.Type.navigationBars());
        } else {
            windowInsetsController.hide(WindowInsets.Type.navigationBars());
        }
        windowInsetsController.setSystemBarsBehavior(1);
    }

    public static boolean l0(Context context) {
        SemWifiDisplayStatus semWifiDisplayStatusSemGetWifiDisplayStatus;
        DisplayManager displayManager = (DisplayManager) context.getSystemService("display");
        if (displayManager == null || (semWifiDisplayStatusSemGetWifiDisplayStatus = displayManager.semGetWifiDisplayStatus()) == null) {
            return false;
        }
        int connectedState = semWifiDisplayStatusSemGetWifiDisplayStatus.getConnectedState();
        android.support.v4.media.e.x("connectedState : ", connectedState, "Edge.DisplayUtils");
        return connectedState == 3 || connectedState == 2;
    }

    public static void l1(Context context) {
        if (b0(context) && c.p0(context)) {
            ((Vibrator) context.getSystemService("vibrator")).vibrate(VibrationEffect.semCreateWaveform(W(context) == 1 && xj.a.f25736v ? HapticFeedbackConstants.semGetVibrationIndex(100) : HapticFeedbackConstants.semGetVibrationIndex(1), -1, VibrationEffect.SemMagnitudeType.TYPE_TOUCH), new VibrationAttributes.Builder().setUsage(18).semAddTag("ALLOWED_IN_BACKGROUND_PROCESS").build());
        }
    }

    public static String m() {
        String str = SemSystemProperties.get("ro.product.vendor.device");
        k.l(str, "get(property)");
        return str;
    }

    public static boolean m0() {
        return n0(ActivityManager.semGetCurrentUser());
    }

    public static String n(String str) {
        return SemSystemProperties.get(str);
    }

    public static boolean n0(int i6) {
        if (!SemPersonaManager.isSecureFolderId(i6) && !SemPersonaManager.isKnoxId(i6) && !SemDualAppManager.isDualAppId(i6) && i6 != 77) {
            return true;
        }
        android.support.v4.media.e.x("Not runnable user = ", i6, "Edge.Utils");
        return false;
    }

    public static String o(String str, String str2) {
        return SemSystemProperties.get(str, str2);
    }

    public static boolean o0(Context context) {
        return n0(tm.a.A().d(context));
    }

    public static UserHandle p() {
        return UserHandle.SEM_ALL;
    }

    public static boolean p0(int i6, boolean z2) {
        if (!z2 || i6 == 0) {
            return false;
        }
        return SemPersonaManager.isKnoxId(i6);
    }

    public static boolean q(String str) {
        return SemFloatingFeature.getInstance().getBoolean(str);
    }

    public static boolean q0(Context context) {
        return xj.a.f25722h && o0(context) && !zn.a.H(context) && !y.i(context) && !zn.a.K(context) && g0(context);
    }

    public static boolean r(String str) {
        SemFloatingFeature semFloatingFeature = SemFloatingFeature.getInstance();
        return semFloatingFeature != null && semFloatingFeature.getBoolean(str);
    }

    public static boolean r0(Context context) {
        SemWifiDisplayStatus semWifiDisplayStatusSemGetWifiDisplayStatus = ((DisplayManager) context.getSystemService("display")).semGetWifiDisplayStatus();
        return semWifiDisplayStatusSemGetWifiDisplayStatus != null && semWifiDisplayStatusSemGetWifiDisplayStatus.getActiveDisplayState() == 2;
    }

    public static String s(CocktailInfo cocktailInfo) {
        String className = cocktailInfo.getClassInfo() != null ? cocktailInfo.getClassInfo().getClassName() : null;
        if (className != null) {
            return className;
        }
        Bundle contentInfo = cocktailInfo.getContentInfo();
        if (contentInfo == null) {
            return null;
        }
        return contentInfo.getString("content");
    }

    public static void s0(Context context, Intent intent) {
        try {
            context.startActivity(intent);
        } catch (ActivityNotFoundException e3) {
            Log.e("Edge.LaunchUtils", e3.getMessage(), e3);
        }
    }

    public static Drawable t(Context context, Cocktail cocktail) {
        if (cocktail == null) {
            return null;
        }
        int i6 = cocktail.getProviderInfo().icon;
        String packageName = cocktail.getProviderInfo().provider.getPackageName();
        int iSemGetUserId = UserHandle.semGetUserId(cocktail.getUid());
        if (i6 == 0) {
            return null;
        }
        try {
            Resources resourcesC = tm.a.H().c(iSemGetUserId, context.getPackageManager(), packageName);
            if (resourcesC == null) {
                return null;
            }
            try {
                return resourcesC.getDrawable(i6, null);
            } catch (Exception e3) {
                Log.e("Edge.CocktailHelper", "getCocktailIcon : Exception : " + e3.toString());
                return null;
            }
        } catch (Exception e10) {
            Log.e("Edge.CocktailHelper", "getCocktailIcon : Exception : " + e10.toString());
            return null;
        }
    }

    public static void t0(Activity activity, Intent intent, int i6) {
        try {
            activity.startActivityForResult(intent, i6);
        } catch (ActivityNotFoundException e3) {
            Log.e("Edge.LaunchUtils", e3.getMessage(), e3);
        }
    }

    public static String u(int i6, int i10, Context context, String str) {
        if ("com.android.calendar".equals(str)) {
            String strY = tm.a.y(context, str, "");
            if (!TextUtils.isEmpty(strY)) {
                return strY;
            }
        }
        if (i6 != 0) {
            Resources resourcesC = tm.a.H().c(i10, context.getPackageManager(), str);
            if (resourcesC != null) {
                try {
                    return resourcesC.getString(i6);
                } catch (Resources.NotFoundException e3) {
                    Log.w("Edge.CocktailHelper", "NotFoundException : " + e3.getMessage());
                }
            }
        }
        return context.getResources().getString(R.string.no_label);
    }

    public static void u0(PendingIntent pendingIntent, Context context) {
        Log.i("Edge.LaunchUtils", "launchAppActivity intent=null,pendingIntent=" + pendingIntent);
        if (pendingIntent == null) {
            Log.i("Edge.LaunchUtils", "Invalid intent for launch");
            return;
        }
        if (((KeyguardManager) context.getSystemService("keyguard")).isKeyguardLocked()) {
            w0(pendingIntent, context, null);
            return;
        }
        try {
            pendingIntent.send(context, 0, null, null, null, null, y(context));
            Log.i("Edge.LaunchUtils", "The pendingIntent is run.");
        } catch (PendingIntent.CanceledException e3) {
            Log.e("Edge.LaunchUtils", e3.getMessage(), e3);
        }
        k9.a.m(0);
    }

    public static String v(Context context, Cocktail cocktail) {
        if (cocktail == null) {
            return context.getResources().getString(R.string.no_label);
        }
        return u(cocktail.getProviderInfo().label, UserHandle.semGetUserId(cocktail.getUid()), context, cocktail.getProviderInfo().provider.getPackageName());
    }

    public static void v0(Context context, Intent intent) {
        try {
            intent.addFlags(268435456);
            context.startActivity(intent);
        } catch (Exception e3) {
            Log.e("Edge.LaunchUtils", e3.getMessage(), e3);
        }
    }

    public static Bitmap w(Context context, int i6, ComponentName componentName, boolean z2, int i10) {
        Drawable drawable;
        String packageName = componentName.getPackageName();
        String className = componentName.getClassName();
        Bitmap bitmapDecodeFile = null;
        if (i6 == 0 || packageName == null || packageName.length() <= 0) {
            drawable = context.getResources().getDrawable(R.drawable.bg_not_preview, null);
        } else {
            if (z2 && className != null && className.length() > 0) {
                if (new File(android.support.v4.media.e.r("//system/cocktail/", className, "/preview.png")).exists()) {
                    try {
                        bitmapDecodeFile = BitmapFactory.decodeFile("/system/cocktail/" + className + "/preview.png");
                    } catch (Exception unused) {
                        Log.e("Edge.CocktailHelper", "getPreviewBitmapFromCSC : Fail to get preview bitmap.");
                    }
                }
                if (bitmapDecodeFile != null) {
                    return bitmapDecodeFile;
                }
            }
            ApplicationInfo applicationInfoB = tm.a.D().b(packageName, i10);
            if (applicationInfoB == null) {
                return BitmapFactory.decodeResource(context.getResources(), R.drawable.bg_not_preview);
            }
            drawable = context.getPackageManager().getDrawable(packageName, i6, applicationInfoB);
        }
        return drawable instanceof BitmapDrawable ? ((BitmapDrawable) drawable).getBitmap() : BitmapFactory.decodeResource(context.getResources(), R.drawable.bg_not_preview);
    }

    /* JADX WARN: Code duplicated, block: B:32:0x009f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:34:0x00a2  */
    /* JADX WARN: Code duplicated, block: B:35:0x00ad  */
    /* JADX WARN: Code duplicated, block: B:38:0x00bd  */
    /* JADX WARN: Code duplicated, block: B:39:0x00c1  */
    public static void w0(PendingIntent pendingIntent, Context context, Intent intent) {
        int i6;
        int iG;
        KeyguardManager keyguardManager = (KeyguardManager) context.getSystemService("keyguard");
        if (intent == null) {
            intent = new Intent();
        }
        Intent intentB = zn.a.z().b(pendingIntent);
        if (intentB != null) {
            ComponentName component = intentB.getComponent();
            if (component != null && component.getPackageName().startsWith("com.samsung.android.app.appsedge") && intentB.getBooleanExtra("launch_pair_app", false)) {
                Log.i("Edge.LaunchUtils", "isNeedToLaunchAfterKeyGuardGone: launch pair app");
                i6 = 3;
            } else if ("android.intent.action.VIEW".equals(intentB.getAction())) {
                List<ResolveInfo> listQueryIntentActivities = context.getPackageManager().queryIntentActivities(intentB, AppTransitionParams.TransitionParams.FLAG_WIDGET);
                if (listQueryIntentActivities.size() != 1) {
                    Log.i("Edge.LaunchUtils", "isNeedToLaunchAfterKeyGuardGone: not only resolve info");
                } else {
                    if (listQueryIntentActivities.get(0).activityInfo.packageName.startsWith("com.android.chrome")) {
                        Log.i("Edge.LaunchUtils", "isNeedToLaunchAfterKeyGuardGone: default app is target");
                    }
                    Log.i("Edge.LaunchUtils", "isNeedToLaunchAfterKeyGuardGone: default app is not target");
                }
                i6 = 2;
            } else {
                if (component != null && component.getPackageName().startsWith("com.android.chrome")) {
                    Log.i("Edge.LaunchUtils", "isNeedToLaunchAfterKeyGuardGone: launch target app");
                    i6 = 2;
                }
                Log.i("Edge.LaunchUtils", "isNeedToLaunchAfterKeyGuardGone: default app is not target");
            }
            iG = b3.g(i6);
            if (iG != 1) {
                intent.putExtra("afterKeyguardGone", true);
                Log.i("Edge.LaunchUtils", "launchAppActivity: afterKeyguardGone set true");
            } else if (iG == 2) {
                intent.putExtra("withAnimation", false);
                Log.i("Edge.LaunchUtils", "launchAppActivity: launch with anim set false");
            }
            if (keyguardManager.isKeyguardSecure()) {
                k9.a.n0(0);
            } else {
                intent.putExtra("dismissIfInsecure", !xj.a.f25717c);
                k9.a.m(100);
            }
            intent.putExtra("ignoreKeyguardState", true);
            keyguardManager.semSetPendingIntentAfterUnlock(pendingIntent, intent);
            Log.i("Edge.LaunchUtils", "The pendingIntent sent to keyguard");
        }
        Log.i("Edge.LaunchUtils", "isNeedToLaunchAfterKeyGuardGone: invalidate intent");
        i6 = 1;
        iG = b3.g(i6);
        if (iG != 1) {
            intent.putExtra("afterKeyguardGone", true);
            Log.i("Edge.LaunchUtils", "launchAppActivity: afterKeyguardGone set true");
        } else if (iG == 2) {
            intent.putExtra("withAnimation", false);
            Log.i("Edge.LaunchUtils", "launchAppActivity: launch with anim set false");
        }
        if (keyguardManager.isKeyguardSecure()) {
            k9.a.n0(0);
        } else {
            intent.putExtra("dismissIfInsecure", !xj.a.f25717c);
            k9.a.m(100);
        }
        intent.putExtra("ignoreKeyguardState", true);
        keyguardManager.semSetPendingIntentAfterUnlock(pendingIntent, intent);
        Log.i("Edge.LaunchUtils", "The pendingIntent sent to keyguard");
    }

    public static rh.a x(Context context, Uri uri) {
        try {
            tm.a.R("CommandWrapper", "getCommand: " + uri);
            ContentResolver contentResolver = context.getContentResolver();
            String string = uri.toString();
            sh.e eVar = new sh.e();
            e(context, eVar);
            Bundle bundle = new Bundle();
            bundle.putBundle("action", eVar.d());
            Bundle bundleCall = contentResolver.call(uri, "method_LOAD", string, bundle);
            if (bundleCall == null) {
                tm.a.R("CommandWrapper", "getCommand: null ret");
                return null;
            }
            int i6 = bundleCall.getInt("response_code");
            if (i6 != 1) {
                tm.a.R("CommandWrapper", "getCommand: responseError " + i6 + bundleCall.getString("response_message") + uri);
                return null;
            }
            if (bundleCall.containsKey("command")) {
                Bundle bundle2 = (Bundle) bundleCall.getParcelable("command");
                if (bundle2 == null) {
                    tm.a.R("CommandWrapper", "getCommand: responseSourceError " + uri);
                    return null;
                }
                rh.a aVar = new rh.a(bundle2);
                int i10 = aVar.f21775i;
                if (i10 != 1 && i10 != 4) {
                    tm.a.R("CommandWrapper", "getCommand: responseStatusError " + i10 + uri);
                }
                return aVar;
            }
            return null;
        } catch (Exception unused) {
            new Exception(b3.e("error getCommand ", uri)).printStackTrace();
        }
    }

    public static void x0(Context context) {
        if (!tm.a.V(context)) {
            Log.i("Edge.LaunchUtils", "SamsungApps Not found");
            Toast.makeText(context, context.getString(R.string.settings_application_not_found), 0).show();
            return;
        }
        Intent intent = new Intent();
        intent.setData(Uri.parse("samsungapps://CategoryList/0000004299"));
        intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "panel");
        intent.addFlags(335544352);
        v0(context, intent);
    }

    public static Bundle y(Context context) {
        Display defaultDisplay = ((WindowManager) context.getSystemService("window")).getDefaultDisplay();
        ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
        activityOptionsMakeBasic.setLaunchDisplayId(defaultDisplay.getDisplayId());
        return activityOptionsMakeBasic.toBundle();
    }

    public static cl.h y0(Context context, Cocktail cocktail) {
        Log.i("Edge.CocktailPanelFactory", "makePanelView: " + cocktail.getCocktailId() + " provider category: " + cocktail.getProviderInfo().category);
        return new cl.h(context, cocktail);
    }

    public static int z(Context context) {
        SemPersonaManager semPersonaManager = (SemPersonaManager) context.getSystemService("persona");
        int kioskId = semPersonaManager.getKioskId();
        return kioskId != -1 ? kioskId : semPersonaManager.getFocusedKnoxId();
    }

    public static void z0(View view) {
        view.semSetBlurInfo(null);
    }
}

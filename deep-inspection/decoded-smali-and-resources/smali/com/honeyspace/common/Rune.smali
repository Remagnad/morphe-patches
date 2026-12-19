.class public final Lcom/honeyspace/common/Rune;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/Rune$Companion;
    }
.end annotation


# static fields
.field private static final APPS_SUPPORT_DISCOVER_TAB:Z

.field private static final APP_TRANSITION_ANIMATION_TYPE:Ljava/lang/String;

.field private static final CSC_FEATURE_COMMON_DISABLE_GOOGLE:Z

.field private static final CSC_FEATURE_SYSTEMUI_CONFIG_RECENT_DEFAULT_LOCK_LIST:Ljava/lang/String;

.field public static final Companion:Lcom/honeyspace/common/Rune$Companion;

.field public static final DISCOVER_PACKAGE_NAME:Ljava/lang/String; = "com.google.android.googlequicksearchbox"

.field public static final DYNAMIC_OVERLAY_WINDOW_SIZE:Z = true

.field private static final ENABLE_ADD_TO_HOME_APPS:Z

.field private static final HARD_KEY_MODEL:Z

.field private static final HOME_SUPPORT_FLOATING_TASKBAR:Z = false

.field private static final HOME_SUPPORT_TASKBAR:Z

.field private static final LOW_END_OPTIMIZATION:Z

.field private static final MODEL_SUPPORT_GALAXY_STORE_ADD_SHORTCUT_TO_HOME:Z

.field private static final OneUI_6_1:I

.field private static final RECENTS_APP_TRANSITION_WITH_CAPTURED_BLUR:Z

.field private static final SMART_MANAGER_FEATURE:Ljava/lang/String;

.field private static final SUPPORT_APP_LOCK:Z

.field private static final SUPPORT_BIXBY:Z

.field private static final SUPPORT_CAPTURED_BLUR:Z

.field private static final SUPPORT_CHINA_MODEL:Z

.field private static final SUPPORT_DESKTOP_MODE:Z

.field private static final SUPPORT_EASY_MODE_WIDGET:Z

.field private static final SUPPORT_EXTRA_DISPLAY:Z

.field private static final SUPPORT_FLIP_TYPE:Z

.field private static final SUPPORT_FOLDABLE_COVER_HOME:Z

.field private static final SUPPORT_FOLDER_ICON_CACHE:Z

.field private static final SUPPORT_FOLDER_LOCK:Z

.field private static final SUPPORT_GOOGLE_DISCOVER:Z

.field private static final SUPPORT_HAPTIC_FEEDBACK_ON_DC_MOTOR:Z

.field public static final SUPPORT_HOME_UP:Z = true

.field private static final SUPPORT_LARGE_EXTRA_DISPLAY:Z

.field private static final SUPPORT_LARGE_SUBDISPLAY:Z

.field private static final SUPPORT_LAUNCHERFACADE:Z

.field private static final SUPPORT_LAUNCHER_MINUS_ONE_PAGE:Z

.field public static final SUPPORT_MAINTAINING_APPS_SCREEN_POT:Z = false

.field private static final SUPPORT_MINIMIZED_SIP:Z

.field private static final SUPPORT_PARTIAL_BLUR:Z

.field private static final SUPPORT_REALTIME_BLUR:Z

.field private static final SUPPORT_SEARCLE:Z

.field private static final SUPPORT_SIMPLIFIED_GESTURE:Z

.field private static final SUPPORT_STACKED_WIDGET_AUTO_ROTATION:Z

.field private static final SUPPORT_TABLET_TYPE:Z

.field private static final SUPPORT_THREE_SPLIT_MODE:Z

.field private static final WIDGET_IMAGE_CACHE:Z

.field private static final buildFlavor:Ljava/lang/String;

.field private static final cscFeature:Lcom/samsung/android/feature/SemCscFeature;

.field private static final floatingFeature:Lcom/samsung/android/feature/SemFloatingFeature;

.field private static final salesCode:Ljava/lang/String;

.field private static final sepVersion:I


# direct methods
.method public static constructor <clinit>()V
    .locals 11

    new-instance v0, Lcom/honeyspace/common/Rune$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/Rune$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-static {}, Lcom/samsung/android/feature/SemFloatingFeature;->getInstance()Lcom/samsung/android/feature/SemFloatingFeature;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/common/Rune;->floatingFeature:Lcom/samsung/android/feature/SemFloatingFeature;

    invoke-static {}, Lcom/samsung/android/feature/SemCscFeature;->getInstance()Lcom/samsung/android/feature/SemCscFeature;

    move-result-object v1

    sput-object v1, Lcom/honeyspace/common/Rune;->cscFeature:Lcom/samsung/android/feature/SemCscFeature;

    const-string v2, "ro.build.flavor"

    invoke-static {v2}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "get(\"ro.build.flavor\")"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object v2, Lcom/honeyspace/common/Rune;->buildFlavor:Ljava/lang/String;

    const-string v3, "ro.build.version.sep"

    const/4 v4, 0x0

    invoke-static {v3, v4}, Landroid/os/SemSystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v3

    sput v3, Lcom/honeyspace/common/Rune;->sepVersion:I

    const v5, 0x24a54

    sput v5, Lcom/honeyspace/common/Rune;->OneUI_6_1:I

    const-string v6, "CscFeature_Common_ConfigYuva"

    const-string v7, ""

    invoke-virtual {v1, v6, v7}, Lcom/samsung/android/feature/SemCscFeature;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v8, "cscFeature.getString(\"Cs\u2026e_Common_ConfigYuva\", \"\")"

    invoke-static {v6, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "discover"

    invoke-static {v6, v8}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    sput-boolean v6, Lcom/honeyspace/common/Rune;->APPS_SUPPORT_DISCOVER_TAB:Z

    const-string v6, "SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_FOLDABLE_TYPE_FLIP"

    invoke-virtual {v0, v6}, Lcom/samsung/android/feature/SemFloatingFeature;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    sput-boolean v6, Lcom/honeyspace/common/Rune;->SUPPORT_FLIP_TYPE:Z

    const-string v6, "SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_FOLDABLE_TYPE_FOLD"

    invoke-virtual {v0, v6}, Lcom/samsung/android/feature/SemFloatingFeature;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    sput-boolean v6, Lcom/honeyspace/common/Rune;->SUPPORT_FOLDABLE_COVER_HOME:Z

    const-string v6, "ro.build.characteristics"

    invoke-static {v6}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v8, "get(\"ro.build.characteristics\")"

    invoke-static {v6, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "tablet"

    invoke-static {v6, v8}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    sput-boolean v6, Lcom/honeyspace/common/Rune;->SUPPORT_TABLET_TYPE:Z

    const-string v6, "SEC_FLOATING_FEATURE_COMMON_SUPPORT_KNOX_DESKTOP"

    invoke-virtual {v0, v6}, Lcom/samsung/android/feature/SemFloatingFeature;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    sput-boolean v6, Lcom/honeyspace/common/Rune;->SUPPORT_DESKTOP_MODE:Z

    const-string v6, "SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_3D_SURFACE_TRANSITION_FLAG"

    invoke-virtual {v0, v6}, Lcom/samsung/android/feature/SemFloatingFeature;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    sput-boolean v6, Lcom/honeyspace/common/Rune;->SUPPORT_REALTIME_BLUR:Z

    const/4 v8, 0x1

    if-nez v6, :cond_0

    const-string v6, "SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_CAPTURED_BLUR"

    invoke-virtual {v0, v6}, Lcom/samsung/android/feature/SemFloatingFeature;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    move v6, v8

    goto :goto_0

    :cond_0
    move v6, v4

    :goto_0
    sput-boolean v6, Lcom/honeyspace/common/Rune;->SUPPORT_CAPTURED_BLUR:Z

    const-string v6, "SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_PARTIAL_BLUR"

    invoke-virtual {v0, v6}, Lcom/samsung/android/feature/SemFloatingFeature;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    sput-boolean v6, Lcom/honeyspace/common/Rune;->SUPPORT_PARTIAL_BLUR:Z

    const-string v6, "CscFeature_Common_SupportFacadeLauncher"

    invoke-virtual {v1, v6}, Lcom/samsung/android/feature/SemCscFeature;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    sput-boolean v6, Lcom/honeyspace/common/Rune;->SUPPORT_LAUNCHERFACADE:Z

    const-string v6, "CscFeature_Launcher_SupportZeroPage"

    invoke-virtual {v1, v6}, Lcom/samsung/android/feature/SemCscFeature;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    sput-boolean v6, Lcom/honeyspace/common/Rune;->SUPPORT_LAUNCHER_MINUS_ONE_PAGE:Z

    const-string v6, "China"

    invoke-static {}, Landroid/os/SemSystemProperties;->getCountryCode()Ljava/lang/String;

    move-result-object v9

    invoke-static {v6, v9, v8}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/honeyspace/common/Rune;->SUPPORT_CHINA_MODEL:Z

    const-string v9, "SEC_FLOATING_FEATURE_LAUNCHER_CONFIG_ANIMATION_TYPE"

    const-string v10, "LowEnd"

    invoke-virtual {v0, v9, v10}, Lcom/samsung/android/feature/SemFloatingFeature;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    sput-object v9, Lcom/honeyspace/common/Rune;->APP_TRANSITION_ANIMATION_TYPE:Ljava/lang/String;

    const-string v9, "CscFeature_SmartManager_ConfigSubFeatures"

    invoke-virtual {v1, v9}, Lcom/samsung/android/feature/SemCscFeature;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    sput-object v9, Lcom/honeyspace/common/Rune;->SMART_MANAGER_FEATURE:Ljava/lang/String;

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_1

    const-string v10, "SMART_MANAGER_FEATURE"

    invoke-static {v9, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "applock"

    invoke-static {v9, v10}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_1

    move v9, v8

    goto :goto_1

    :cond_1
    move v9, v4

    :goto_1
    sput-boolean v9, Lcom/honeyspace/common/Rune;->SUPPORT_APP_LOCK:Z

    if-eqz v9, :cond_2

    if-eqz v6, :cond_2

    move v6, v8

    goto :goto_2

    :cond_2
    move v6, v4

    :goto_2
    sput-boolean v6, Lcom/honeyspace/common/Rune;->SUPPORT_FOLDER_LOCK:Z

    const-string v6, "SEC_FLOATING_FEATURE_FRAMEWORK_CONFIG_FRAME_SPLIT_COUNT"

    invoke-virtual {v0, v6}, Lcom/samsung/android/feature/SemFloatingFeature;->getInt(Ljava/lang/String;)I

    move-result v6

    rem-int/lit8 v6, v6, 0xa

    const/4 v9, 0x3

    if-ne v6, v9, :cond_3

    move v6, v8

    goto :goto_3

    :cond_3
    move v6, v4

    :goto_3
    sput-boolean v6, Lcom/honeyspace/common/Rune;->SUPPORT_THREE_SPLIT_MODE:Z

    const-string v6, "SEC_FLOATING_FEATURE_AUDIO_SUPPORT_DC_MOTOR_HAPTIC_FEEDBACK"

    invoke-virtual {v0, v6}, Lcom/samsung/android/feature/SemFloatingFeature;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    sput-boolean v6, Lcom/honeyspace/common/Rune;->SUPPORT_HAPTIC_FEEDBACK_ON_DC_MOTOR:Z

    const-string v6, "CscFeature_Common_DisableGoogle"

    invoke-virtual {v1, v6, v4}, Lcom/samsung/android/feature/SemCscFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/honeyspace/common/Rune;->CSC_FEATURE_COMMON_DISABLE_GOOGLE:Z

    const-string v6, "CscFeature_Common_SupportMinimizedSip"

    invoke-virtual {v1, v6}, Lcom/samsung/android/feature/SemCscFeature;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    sput-boolean v6, Lcom/honeyspace/common/Rune;->SUPPORT_MINIMIZED_SIP:Z

    const-string v6, "CscFeature_GMS_DisableGoogleDiscover"

    invoke-virtual {v1, v6}, Lcom/samsung/android/feature/SemCscFeature;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_4

    const-string v6, "SEC_FLOATING_FEATURE_LAUNCHER_CONFIG_ZERO_PAGE_PACKAGE_NAMES"

    invoke-virtual {v0, v6, v7}, Lcom/samsung/android/feature/SemFloatingFeature;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v9, "floatingFeature.getStrin\u2026     \"\"\n                )"

    invoke-static {v6, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "com.google.android.googlequicksearchbox"

    invoke-static {v6, v9}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_4

    move v6, v8

    goto :goto_4

    :cond_4
    move v6, v4

    :goto_4
    sput-boolean v6, Lcom/honeyspace/common/Rune;->SUPPORT_GOOGLE_DISCOVER:Z

    const-string v6, "SEC_FLOATING_FEATURE_LAUNCHER_SUPPORT_TASKBAR"

    invoke-virtual {v0, v6}, Lcom/samsung/android/feature/SemFloatingFeature;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    sput-boolean v6, Lcom/honeyspace/common/Rune;->HOME_SUPPORT_TASKBAR:Z

    const-string v6, "CscFeature_SystemUI_ConfigRecentDefaultLockList"

    invoke-virtual {v1, v6}, Lcom/samsung/android/feature/SemCscFeature;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v6, "cscFeature.getString(\n  \u2026efaultLockList\"\n        )"

    invoke-static {v1, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object v1, Lcom/honeyspace/common/Rune;->CSC_FEATURE_SYSTEMUI_CONFIG_RECENT_DEFAULT_LOCK_LIST:Ljava/lang/String;

    const-string v1, "SEC_FLOATING_FEATURE_LOCKSCREEN_CONFIG_SUBDISPLAY_POLICY"

    invoke-virtual {v0, v1, v7}, Lcom/samsung/android/feature/SemFloatingFeature;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "floatingFeature.getStrin\u2026\n            \"\"\n        )"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "LARGESCREEN"

    invoke-static {v6, v7}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    sput-boolean v6, Lcom/honeyspace/common/Rune;->SUPPORT_LARGE_SUBDISPLAY:Z

    const-string v6, "a10eve"

    invoke-static {v2, v6}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_6

    const-string v6, "a10eu"

    invoke-static {v2, v6}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_6

    const-string v6, "a32xkdi"

    invoke-static {v2, v6}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_6

    const-string v6, "a22exdcm"

    invoke-static {v2, v6}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_6

    const-string v6, "a23exdcm"

    invoke-static {v2, v6}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_6

    const-string v6, "a233ex"

    invoke-static {v2, v6}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_6

    const-string v6, "a23exkdi"

    invoke-static {v2, v6}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_6

    const-string v6, "a23exrkt"

    invoke-static {v2, v6}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_5

    goto :goto_5

    :cond_5
    move v6, v4

    goto :goto_6

    :cond_6
    :goto_5
    move v6, v8

    :goto_6
    sput-boolean v6, Lcom/honeyspace/common/Rune;->SUPPORT_EASY_MODE_WIDGET:Z

    invoke-static {}, Lcom/sec/android/app/launcher/plugins/SystemPropertiesWrapper;->getSalesCode()Ljava/lang/String;

    move-result-object v6

    sput-object v6, Lcom/honeyspace/common/Rune;->salesCode:Ljava/lang/String;

    const-string v7, "a35xtfn"

    invoke-static {v2, v7}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_7

    const-string v7, "a25xtfn"

    invoke-static {v2, v7}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_7

    const-string v7, "a15xtfn"

    invoke-static {v2, v7}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_7

    const-string v7, "a23xqtfn"

    invoke-static {v2, v7}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_7

    const-string v7, "a54xtfn"

    invoke-static {v2, v7}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_7

    const-string v7, "a23xqtfnssu"

    invoke-static {v2, v7}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_7

    const-string v7, "a14xmtfn"

    invoke-static {v2, v7}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_7

    const-string v7, "a53xtfn"

    invoke-static {v2, v7}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_8

    :cond_7
    const-string v2, "TFN"

    invoke-static {v6, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9

    const-string v2, "TFA"

    invoke-static {v6, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9

    const-string v2, "TFV"

    invoke-static {v6, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9

    const-string v2, "TFO"

    invoke-static {v6, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9

    const-string v2, "TFC"

    invoke-static {v6, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    goto :goto_7

    :cond_8
    move v2, v4

    goto :goto_8

    :cond_9
    :goto_7
    move v2, v8

    :goto_8
    sput-boolean v2, Lcom/honeyspace/common/Rune;->ENABLE_ADD_TO_HOME_APPS:Z

    sput-boolean v8, Lcom/honeyspace/common/Rune;->SUPPORT_FOLDER_ICON_CACHE:Z

    invoke-static {}, Lcom/sec/android/app/launcher/plugins/RuneUtils;->isLowEndDevice()Z

    move-result v2

    xor-int/2addr v2, v8

    sput-boolean v2, Lcom/honeyspace/common/Rune;->RECENTS_APP_TRANSITION_WITH_CAPTURED_BLUR:Z

    if-lt v3, v5, :cond_a

    move v2, v8

    goto :goto_9

    :cond_a
    move v2, v4

    :goto_9
    sput-boolean v2, Lcom/honeyspace/common/Rune;->WIDGET_IMAGE_CACHE:Z

    const-string v2, "SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_STACK_WIDGET_AUTO_ROTATION"

    invoke-virtual {v0, v2}, Lcom/samsung/android/feature/SemFloatingFeature;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    sput-boolean v2, Lcom/honeyspace/common/Rune;->SUPPORT_STACKED_WIDGET_AUTO_ROTATION:Z

    const-string v2, "SEC_FLOATING_FEATURE_FRAMEWORK_CONFIG_NAVIGATION_BAR_THEME"

    invoke-virtual {v0, v2}, Lcom/samsung/android/feature/SemFloatingFeature;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v9, "floatingFeature\n        \u2026IG_NAVIGATION_BAR_THEME\")"

    invoke-static {v7, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "SupportHardKeyNavigationBar"

    invoke-static {v7, v10}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    sput-boolean v7, Lcom/honeyspace/common/Rune;->HARD_KEY_MODEL:Z

    const-string v7, "INS"

    invoke-static {v7, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_c

    const-string v7, "INU"

    invoke-static {v7, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b

    goto :goto_a

    :cond_b
    move v6, v4

    goto :goto_b

    :cond_c
    :goto_a
    move v6, v8

    :goto_b
    sput-boolean v6, Lcom/honeyspace/common/Rune;->MODEL_SUPPORT_GALAXY_STORE_ADD_SHORTCUT_TO_HOME:Z

    invoke-static {}, Lcom/sec/android/app/launcher/plugins/RuneUtils;->isLowEndDevice()Z

    move-result v6

    sput-boolean v6, Lcom/honeyspace/common/Rune;->LOW_END_OPTIMIZATION:Z

    const-string v6, "ro.com.google.cdb.spa1"

    invoke-static {v6}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "bsxasm1"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_e

    const-string v6, "ro.bbt.support.circle2search"

    invoke-static {v6}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "true"

    invoke-static {v7, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    goto :goto_c

    :cond_d
    move v6, v4

    goto :goto_d

    :cond_e
    :goto_c
    move v6, v8

    :goto_d
    sput-boolean v6, Lcom/honeyspace/common/Rune;->SUPPORT_SEARCLE:Z

    const-string v7, "SEC_FLOATING_FEATURE_COMMON_SUPPORT_BIXBY"

    invoke-static {v7}, Lcom/sec/android/app/launcher/plugins/FloatingFeatureWrapper;->getBoolean(Ljava/lang/String;)Z

    move-result v7

    sput-boolean v7, Lcom/honeyspace/common/Rune;->SUPPORT_BIXBY:Z

    invoke-static {}, Lcom/samsung/android/feature/SemFloatingFeature;->getInstance()Lcom/samsung/android/feature/SemFloatingFeature;

    move-result-object v7

    const-string v10, "SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_LARGE_COVER_SCREEN"

    invoke-virtual {v7, v10}, Lcom/samsung/android/feature/SemFloatingFeature;->getBoolean(Ljava/lang/String;)Z

    move-result v7

    sput-boolean v7, Lcom/honeyspace/common/Rune;->SUPPORT_LARGE_EXTRA_DISPLAY:Z

    if-nez v7, :cond_10

    invoke-static {}, Lcom/samsung/android/feature/SemFloatingFeature;->getInstance()Lcom/samsung/android/feature/SemFloatingFeature;

    move-result-object v7

    invoke-virtual {v7, v1}, Lcom/samsung/android/feature/SemFloatingFeature;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v7, "getInstance().getString(\u2026LAY_POLICY\"\n            )"

    invoke-static {v1, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "WATCHFACE"

    invoke-static {v1, v7}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_e

    :cond_f
    move v1, v4

    goto :goto_f

    :cond_10
    :goto_e
    move v1, v8

    :goto_f
    sput-boolean v1, Lcom/honeyspace/common/Rune;->SUPPORT_EXTRA_DISPLAY:Z

    const-string v1, "ro.product.first_api_level"

    invoke-static {v1, v4}, Landroid/os/SemSystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v7

    const/16 v10, 0x22

    if-ne v7, v10, :cond_11

    invoke-virtual {v0, v2}, Lcom/samsung/android/feature/SemFloatingFeature;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "SupportLegacyGestureOptions"

    invoke-static {v0, v2}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_11

    if-nez v6, :cond_11

    goto :goto_10

    :cond_11
    if-lt v3, v5, :cond_13

    invoke-static {v1, v4}, Landroid/os/SemSystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ge v0, v10, :cond_12

    if-eqz v6, :cond_13

    :cond_12
    move v4, v8

    :cond_13
    :goto_10
    sput-boolean v4, Lcom/honeyspace/common/Rune;->SUPPORT_SIMPLIFIED_GESTURE:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$getAPPS_SUPPORT_DISCOVER_TAB$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->APPS_SUPPORT_DISCOVER_TAB:Z

    return v0
.end method

.method public static final synthetic access$getAPP_TRANSITION_ANIMATION_TYPE$cp()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/honeyspace/common/Rune;->APP_TRANSITION_ANIMATION_TYPE:Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$getCSC_FEATURE_COMMON_DISABLE_GOOGLE$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->CSC_FEATURE_COMMON_DISABLE_GOOGLE:Z

    return v0
.end method

.method public static final synthetic access$getCSC_FEATURE_SYSTEMUI_CONFIG_RECENT_DEFAULT_LOCK_LIST$cp()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/honeyspace/common/Rune;->CSC_FEATURE_SYSTEMUI_CONFIG_RECENT_DEFAULT_LOCK_LIST:Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$getENABLE_ADD_TO_HOME_APPS$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->ENABLE_ADD_TO_HOME_APPS:Z

    return v0
.end method

.method public static final synthetic access$getHARD_KEY_MODEL$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->HARD_KEY_MODEL:Z

    return v0
.end method

.method public static final synthetic access$getHOME_SUPPORT_FLOATING_TASKBAR$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->HOME_SUPPORT_FLOATING_TASKBAR:Z

    return v0
.end method

.method public static final synthetic access$getHOME_SUPPORT_TASKBAR$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->HOME_SUPPORT_TASKBAR:Z

    return v0
.end method

.method public static final synthetic access$getLOW_END_OPTIMIZATION$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->LOW_END_OPTIMIZATION:Z

    return v0
.end method

.method public static final synthetic access$getMODEL_SUPPORT_GALAXY_STORE_ADD_SHORTCUT_TO_HOME$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->MODEL_SUPPORT_GALAXY_STORE_ADD_SHORTCUT_TO_HOME:Z

    return v0
.end method

.method public static final synthetic access$getRECENTS_APP_TRANSITION_WITH_CAPTURED_BLUR$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->RECENTS_APP_TRANSITION_WITH_CAPTURED_BLUR:Z

    return v0
.end method

.method public static final synthetic access$getSUPPORT_APP_LOCK$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->SUPPORT_APP_LOCK:Z

    return v0
.end method

.method public static final synthetic access$getSUPPORT_BIXBY$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->SUPPORT_BIXBY:Z

    return v0
.end method

.method public static final synthetic access$getSUPPORT_CAPTURED_BLUR$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->SUPPORT_CAPTURED_BLUR:Z

    return v0
.end method

.method public static final synthetic access$getSUPPORT_CHINA_MODEL$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->SUPPORT_CHINA_MODEL:Z

    return v0
.end method

.method public static final synthetic access$getSUPPORT_DESKTOP_MODE$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->SUPPORT_DESKTOP_MODE:Z

    return v0
.end method

.method public static final synthetic access$getSUPPORT_EASY_MODE_WIDGET$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->SUPPORT_EASY_MODE_WIDGET:Z

    return v0
.end method

.method public static final synthetic access$getSUPPORT_EXTRA_DISPLAY$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->SUPPORT_EXTRA_DISPLAY:Z

    return v0
.end method

.method public static final synthetic access$getSUPPORT_FLIP_TYPE$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->SUPPORT_FLIP_TYPE:Z

    return v0
.end method

.method public static final synthetic access$getSUPPORT_FOLDABLE_COVER_HOME$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->SUPPORT_FOLDABLE_COVER_HOME:Z

    return v0
.end method

.method public static final synthetic access$getSUPPORT_FOLDER_ICON_CACHE$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->SUPPORT_FOLDER_ICON_CACHE:Z

    return v0
.end method

.method public static final synthetic access$getSUPPORT_FOLDER_LOCK$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->SUPPORT_FOLDER_LOCK:Z

    return v0
.end method

.method public static final synthetic access$getSUPPORT_GOOGLE_DISCOVER$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->SUPPORT_GOOGLE_DISCOVER:Z

    return v0
.end method

.method public static final synthetic access$getSUPPORT_HAPTIC_FEEDBACK_ON_DC_MOTOR$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->SUPPORT_HAPTIC_FEEDBACK_ON_DC_MOTOR:Z

    return v0
.end method

.method public static final synthetic access$getSUPPORT_LARGE_EXTRA_DISPLAY$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->SUPPORT_LARGE_EXTRA_DISPLAY:Z

    return v0
.end method

.method public static final synthetic access$getSUPPORT_LARGE_SUBDISPLAY$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->SUPPORT_LARGE_SUBDISPLAY:Z

    return v0
.end method

.method public static final synthetic access$getSUPPORT_LAUNCHERFACADE$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->SUPPORT_LAUNCHERFACADE:Z

    return v0
.end method

.method public static final synthetic access$getSUPPORT_LAUNCHER_MINUS_ONE_PAGE$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->SUPPORT_LAUNCHER_MINUS_ONE_PAGE:Z

    return v0
.end method

.method public static final synthetic access$getSUPPORT_MINIMIZED_SIP$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->SUPPORT_MINIMIZED_SIP:Z

    return v0
.end method

.method public static final synthetic access$getSUPPORT_PARTIAL_BLUR$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->SUPPORT_PARTIAL_BLUR:Z

    return v0
.end method

.method public static final synthetic access$getSUPPORT_REALTIME_BLUR$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->SUPPORT_REALTIME_BLUR:Z

    return v0
.end method

.method public static final synthetic access$getSUPPORT_SEARCLE$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->SUPPORT_SEARCLE:Z

    return v0
.end method

.method public static final synthetic access$getSUPPORT_SIMPLIFIED_GESTURE$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->SUPPORT_SIMPLIFIED_GESTURE:Z

    return v0
.end method

.method public static final synthetic access$getSUPPORT_STACKED_WIDGET_AUTO_ROTATION$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->SUPPORT_STACKED_WIDGET_AUTO_ROTATION:Z

    return v0
.end method

.method public static final synthetic access$getSUPPORT_TABLET_TYPE$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->SUPPORT_TABLET_TYPE:Z

    return v0
.end method

.method public static final synthetic access$getSUPPORT_THREE_SPLIT_MODE$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->SUPPORT_THREE_SPLIT_MODE:Z

    return v0
.end method

.method public static final synthetic access$getWIDGET_IMAGE_CACHE$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/common/Rune;->WIDGET_IMAGE_CACHE:Z

    return v0
.end method

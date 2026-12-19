.class public final Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;
.super Landroid/app/DialogFragment;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog$Companion;
    }
.end annotation


# static fields
.field private static final CLASS_INTERFACE_METHOD:Ljava/lang/String; = "android.content.pm.IPackageManager$Stub"

.field private static final CLASS_SERVICE_MANAGER:Ljava/lang/String; = "android.os.ServiceManager"

.field public static final Companion:Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog$Companion;

.field private static final FRAGMENT_TAG:Ljava/lang/String; = "DisableAppConfirm"

.field private static final KEY_APPLICATION_ENABLED_SETTING:Ljava/lang/String; = "setApplicationEnabledSetting"

.field private static final KEY_GET_SERVICE:Ljava/lang/String; = "getService"

.field private static final KEY_INTERFACE:Ljava/lang/String; = "asInterface"

.field private static final KEY_LABEL:Ljava/lang/String; = "label"

.field private static final KEY_PACKAGE:Ljava/lang/String; = "package"

.field private static screenId:Ljava/lang/String;

.field private static taskOnDismissed:Ljava/lang/Runnable;


# instance fields
.field private final TAG:Ljava/lang/String;

.field private configChecker:Lcom/honeyspace/common/utils/ConfigChecker;

.field private label:Ljava/lang/String;

.field private packageName:Ljava/lang/String;

.field private final saLogging$delegate:Lmm/d;

.field private userId:I


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->Companion:Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog$Companion;

    const-string v0, ""

    sput-object v0, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->screenId:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/DialogFragment;-><init>()V

    const-string v0, "DisableAppConfirmationDialog"

    iput-object v0, p0, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->TAG:Ljava/lang/String;

    new-instance v0, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog$saLogging$2;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog$saLogging$2;-><init>(Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->saLogging$delegate:Lmm/d;

    return-void
.end method

.method public static synthetic a(Landroid/app/Activity;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->onCreateDialog$lambda$1(Landroid/app/Activity;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static final synthetic access$setScreenId$cp(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->screenId:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$setTaskOnDismissed$cp(Ljava/lang/Runnable;)V
    .locals 0

    sput-object p0, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->taskOnDismissed:Ljava/lang/Runnable;

    return-void
.end method

.method private final disableKnoxApp()V
    .locals 12

    const-class v0, Ljava/lang/String;

    const/4 v1, 0x1

    :try_start_0
    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/os/IBinder;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-array v3, v1, [Ljava/lang/Class;

    aput-object v0, v3, v4

    const/4 v5, 0x5

    new-array v6, v5, [Ljava/lang/Class;

    aput-object v0, v6, v4

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v1

    const/4 v8, 0x2

    aput-object v7, v6, v8

    const/4 v9, 0x3

    aput-object v7, v6, v9

    const/4 v7, 0x4

    aput-object v0, v6, v7

    const-string v0, "android.content.pm.IPackageManager$Stub"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v10, "asInterface"

    invoke-static {v2, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/Class;

    invoke-virtual {v0, v10, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    const-string v2, "android.os.ServiceManager"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v10, "getService"

    invoke-static {v3, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/Class;

    invoke-virtual {v2, v10, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    new-array v3, v1, [Ljava/lang/Object;

    new-array v10, v1, [Ljava/lang/Object;

    const-string v11, "package"

    aput-object v11, v10, v4

    const/4 v11, 0x0

    invoke-virtual {v2, v11, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v3, v4

    invoke-virtual {v0, v11, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "setApplicationEnabledSetting"

    invoke-static {v6, v5}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v2, v1}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    :goto_0
    if-eqz v2, :cond_1

    new-array v3, v5, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->packageName:Ljava/lang/String;

    aput-object v5, v3, v4

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v3, v8

    iget v1, p0, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->userId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v3, v9

    const-string v1, ""

    aput-object v1, v3, v7

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->TAG:Ljava/lang/String;

    const-string v0, "PackageManager Reflection error"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    return-void
.end method

.method private final getDisableMessage()Ljava/lang/String;
    .locals 4

    sget v0, Lcom/honeyspace/ui/common/R$string;->disable_message:I

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->label:Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v3, 0x1

    aput-object v2, v1, v3

    invoke-virtual {p0, v0, v1}, Landroid/app/Fragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "getString(R.string.disable_message, label, label)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final getSaLogging()Lcom/honeyspace/common/log/SALogging;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->saLogging$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/log/SALogging;

    return-object p0
.end method

.method private final isKnoxMode()Z
    .locals 0

    invoke-static {}, Landroid/os/UserHandle;->semGetMyUserId()I

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/knox/SemPersonaManager;->isKnoxId(I)Z

    move-result p0

    return p0
.end method

.method private static final onCreateDialog$lambda$1(Landroid/app/Activity;Landroid/content/DialogInterface;)V
    .locals 1

    const-string v0, "null cannot be cast to non-null type android.app.AlertDialog"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/app/AlertDialog;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    const-string v0, "dialogInterface as Alert\u2026nterface.BUTTON_POSITIVE)"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v0, Lcom/honeyspace/ui/common/R$color;->dialog_functional_confirm_text_color:I

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 24

    move-object/from16 v0, p0

    const-string v1, "Disabling has been failed"

    const-string v2, "dialog"

    move-object/from16 v3, p1

    invoke-static {v3, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, -0x1

    const-string v3, "context"

    move/from16 v4, p2

    if-ne v4, v2, :cond_2

    const/4 v2, 0x1

    :try_start_0
    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->isKnoxMode()Z

    move-result v4

    if-nez v4, :cond_0

    iget v4, v0, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->userId:I

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v5

    invoke-virtual {v5}, Landroid/os/UserHandle;->hashCode()I

    move-result v5

    if-eq v4, v5, :cond_0

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->disableKnoxApp()V

    goto :goto_0

    :cond_0
    iget-object v4, v0, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->packageName:Ljava/lang/String;

    if-eqz v4, :cond_1

    invoke-virtual/range {p0 .. p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    if-eqz v5, :cond_1

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-virtual {v5, v4, v6, v7}, Landroid/content/pm/PackageManager;->setApplicationEnabledSetting(Ljava/lang/String;II)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    invoke-virtual/range {p0 .. p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-static {v4, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :catch_1
    invoke-virtual/range {p0 .. p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-static {v4, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    :cond_1
    :goto_0
    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object v4

    invoke-virtual/range {p0 .. p0}, Landroid/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v6, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->screenId:Ljava/lang/String;

    const-string v7, "1084"

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v12, 0x38

    const/4 v13, 0x0

    invoke-static/range {v4 .. v13}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    goto :goto_1

    :cond_2
    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object v14

    invoke-virtual/range {p0 .. p0}, Landroid/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v15

    invoke-static {v15, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v16, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->screenId:Ljava/lang/String;

    const-string v17, "1083"

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x38

    const/16 v23, 0x0

    invoke-static/range {v14 .. v23}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    :goto_1
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    const-string v0, "newConfig"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroid/app/Fragment;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->configChecker:Lcom/honeyspace/common/utils/ConfigChecker;

    const/4 v1, 0x0

    const-string v2, "configChecker"

    if-eqz v0, :cond_3

    invoke-virtual {v0, p1}, Lcom/honeyspace/common/utils/ConfigChecker;->isDarkModeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->configChecker:Lcom/honeyspace/common/utils/ConfigChecker;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/honeyspace/common/utils/ConfigChecker;->isNewDexModeChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_0
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    :goto_0
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object p0

    if-eqz p0, :cond_2

    sget-object p1, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->Companion:Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog$Companion;

    invoke-virtual {p1, p0}, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog$Companion;->dismiss(Landroid/app/Activity;)V

    :cond_2
    return-void

    :cond_3
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    invoke-super {p0, p1}, Landroid/app/DialogFragment;->onCreate(Landroid/os/Bundle;)V

    new-instance p1, Lcom/honeyspace/common/utils/ConfigChecker;

    invoke-virtual {p0}, Landroid/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    const-string v1, "resources.configuration"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p1, v0}, Lcom/honeyspace/common/utils/ConfigChecker;-><init>(Landroid/content/res/Configuration;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->configChecker:Lcom/honeyspace/common/utils/ConfigChecker;

    invoke-virtual {p0}, Landroid/app/Fragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    const-string v0, "package"

    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->packageName:Ljava/lang/String;

    const-string v0, "label"

    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->label:Ljava/lang/String;

    const-string v0, "android.intent.extra.USER"

    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->userId:I

    :cond_0
    return-void
.end method

.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 3

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object p1

    new-instance v0, Landroid/app/AlertDialog$Builder;

    new-instance v1, Landroid/view/ContextThemeWrapper;

    sget v2, Lcom/honeyspace/ui/common/R$style;->Theme_AppCompat_DayNight_Dialog_Alert:I

    invoke-direct {v1, p1, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->label:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$string;->multi_select_disable:I

    invoke-virtual {v0, v1, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$string;->cancel:I

    invoke-virtual {v0, v1, p0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->getDisableMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    const-string v0, "Builder(\n            Con\u2026ge)\n            .create()"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/ui/common/util/a;

    invoke-direct {v0, p1}, Lcom/honeyspace/ui/common/util/a;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    return-object p0
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    if-eqz p1, :cond_0

    invoke-super {p0, p1}, Landroid/app/DialogFragment;->onDismiss(Landroid/content/DialogInterface;)V

    :cond_0
    sget-object p0, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->taskOnDismissed:Ljava/lang/Runnable;

    if-eqz p0, :cond_1

    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    const/4 p0, 0x0

    sput-object p0, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->taskOnDismissed:Ljava/lang/Runnable;

    return-void
.end method

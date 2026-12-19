.class public final Lcom/honeyspace/ui/common/model/ChangeDialer;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/model/ChangeDialer$Companion;
    }
.end annotation


# static fields
.field private static final COMPONENT_NAME_OEM:Ljava/lang/String;

.field private static final COMPONENT_NAME_TDIALER:Ljava/lang/String;

.field public static final Companion:Lcom/honeyspace/ui/common/model/ChangeDialer$Companion;

.field public static final KEY_PREF_CURRENT_SET_DIALER:Ljava/lang/String; = "current_set_dialer_pref"

.field public static final KEY_PREF_NEED_TO_CHANGE_WORKSPACE:Ljava/lang/String; = "need_to_change_workspace_pref"

.field private static final MODE_EASY:I = 0x1

.field private static final MODE_HOMEONLY:I = 0x2

.field private static final MODE_NORMAL:I = 0x0

.field public static final PRE_FIX_COVER:Ljava/lang/String; = "cover_"

.field private static final SET_CUSTOM_DIALER:I = 0x1

.field private static final SET_OEM_DIALER:I


# instance fields
.field private final context:Landroid/content/Context;

.field private final spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/honeyspace/ui/common/model/ChangeDialer$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/model/ChangeDialer$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/model/ChangeDialer;->Companion:Lcom/honeyspace/ui/common/model/ChangeDialer$Companion;

    new-instance v0, Landroid/content/ComponentName;

    sget-object v1, Lcom/honeyspace/sdk/ComponentConstants;->INSTANCE:Lcom/honeyspace/sdk/ComponentConstants;

    const-string v2, "Y29tLnNrdC5wcm9kLmRpYWxlcg=="

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/ComponentConstants;->getComponent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "Y29tLnNrdC5wcm9kLmRpYWxlci5hY3Rpdml0aWVzLm1haW4uTWFpbkFjdGl2aXR5"

    invoke-virtual {v1, v3}, Lcom/honeyspace/sdk/ComponentConstants;->getComponent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/model/ChangeDialer;->COMPONENT_NAME_TDIALER:Ljava/lang/String;

    new-instance v0, Landroid/content/ComponentName;

    const-string v2, "Y29tLnNhbXN1bmcuYW5kcm9pZC5kaWFsZXI="

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/ComponentConstants;->getComponent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "Y29tLnNhbXN1bmcuYW5kcm9pZC5kaWFsZXIuRGlhbHRhY3RzQWN0aXZpdHk="

    invoke-virtual {v1, v3}, Lcom/honeyspace/sdk/ComponentConstants;->getComponent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/model/ChangeDialer;->COMPONENT_NAME_OEM:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/di/HoneySpaceInfo;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "spaceInfo"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/ChangeDialer;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/model/ChangeDialer;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    const-string p1, "ChangeDialer"

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/ChangeDialer;->tag:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$getCOMPONENT_NAME_OEM$cp()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/model/ChangeDialer;->COMPONENT_NAME_OEM:Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$getCOMPONENT_NAME_TDIALER$cp()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/model/ChangeDialer;->COMPONENT_NAME_TDIALER:Ljava/lang/String;

    return-object v0
.end method

.method private final getCurrentMode()I
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/model/ChangeDialer;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x2

    return p0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/model/ChangeDialer;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {p0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isEasySpace()Z

    move-result p0

    return p0
.end method

.method private final getCurrentSetDialer(Lcom/honeyspace/sdk/database/field/DisplayType;)I
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/ChangeDialer;->context:Landroid/content/Context;

    const-string v0, "com.sec.android.app.launcher.prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne p1, v0, :cond_0

    const-string p1, "cover_"

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    const-string v0, "current_set_dialer_pref"

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, -0x1

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method


# virtual methods
.method public final clearNeedToChangeWorkspacePref(Lcom/honeyspace/sdk/database/field/DisplayType;)V
    .locals 2

    const-string v0, "displayType"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne p1, v0, :cond_0

    const-string p1, "cover_"

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/model/ChangeDialer;->context:Landroid/content/Context;

    const-string v0, "com.sec.android.app.launcher.prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "need_to_change_workspace_pref"

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final getNeedToChangeWorkspace(Lcom/honeyspace/sdk/database/field/DisplayType;)I
    .locals 2

    const-string v0, "displayType"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/ChangeDialer;->context:Landroid/content/Context;

    const-string v0, "com.sec.android.app.launcher.prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne p1, v0, :cond_0

    const-string p1, "cover_"

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    const-string v0, "need_to_change_workspace_pref"

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, -0x1

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/ChangeDialer;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final isSupportChangeTDialer()Z
    .locals 1

    const-string p0, "SKC"

    invoke-static {}, Landroid/os/SemSystemProperties;->getSalesCode()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, "SKT"

    invoke-static {}, Landroid/os/SemSystemProperties;->getSalesCode()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public final needToChangeDialer(ILcom/honeyspace/sdk/database/field/DisplayType;)Z
    .locals 2

    const-string v0, "displayType"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p2}, Lcom/honeyspace/ui/common/model/ChangeDialer;->getCurrentSetDialer(Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result p2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/model/ChangeDialer;->getCurrentMode()I

    move-result p0

    const/4 v0, -0x1

    const/4 v1, 0x1

    if-eq p2, v0, :cond_1

    shl-int p0, v1, p0

    and-int/2addr p0, p2

    const/4 p2, 0x0

    if-lez p0, :cond_0

    move p0, v1

    goto :goto_0

    :cond_0
    move p0, p2

    :goto_0
    if-ne p0, p1, :cond_1

    return p2

    :cond_1
    return v1
.end method

.method public final needToChangeWorkspace(Lcom/honeyspace/sdk/database/field/DisplayType;)Z
    .locals 2

    const-string v0, "displayType"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/model/ChangeDialer;->getNeedToChangeWorkspace(Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/model/ChangeDialer;->getCurrentSetDialer(Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v0

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/model/ChangeDialer;->getNeedToChangeWorkspace(Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result p0

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final saveCurrentSetDialerPref(ILcom/honeyspace/sdk/database/field/DisplayType;)V
    .locals 3

    const-string v0, "displayType"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p2}, Lcom/honeyspace/ui/common/model/ChangeDialer;->getCurrentSetDialer(Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/model/ChangeDialer;->getCurrentMode()I

    move-result v1

    const/4 v2, -0x1

    if-eq v0, v2, :cond_0

    const/4 v2, 0x1

    shl-int/2addr v2, v1

    not-int v2, v2

    and-int/2addr v0, v2

    shl-int/2addr p1, v1

    or-int/2addr p1, v0

    goto :goto_0

    :cond_0
    shl-int/2addr p1, v1

    :goto_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/model/ChangeDialer;->context:Landroid/content/Context;

    const-string v0, "com.sec.android.app.launcher.prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne p2, v0, :cond_1

    const-string p2, "cover_"

    goto :goto_1

    :cond_1
    const-string p2, ""

    :goto_1
    const-string v0, "current_set_dialer_pref"

    invoke-virtual {p2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final saveNeedToChangeWorkspacePref(ILcom/honeyspace/sdk/database/field/DisplayType;)V
    .locals 2

    const-string v0, "displayType"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne p2, v0, :cond_0

    const-string p2, "cover_"

    goto :goto_0

    :cond_0
    const-string p2, ""

    :goto_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/model/ChangeDialer;->context:Landroid/content/Context;

    const-string v0, "com.sec.android.app.launcher.prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "need_to_change_workspace_pref"

    invoke-virtual {p2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

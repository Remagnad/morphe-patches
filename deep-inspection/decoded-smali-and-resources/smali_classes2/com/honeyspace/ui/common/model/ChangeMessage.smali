.class public final Lcom/honeyspace/ui/common/model/ChangeMessage;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/model/ChangeMessage$Companion;
    }
.end annotation


# static fields
.field public static final ACTION_REQ_HOTSEAT_CHANGE_TO_SM:Ljava/lang/String; = "com.samsung.android.messaging.action.REQ_HOTSEAT_CHANGE_TO_SM"

.field private static final COMPONENT_NAME_AM:Ljava/lang/String;

.field private static final COMPONENT_NAME_SM:Ljava/lang/String;

.field public static final Companion:Lcom/honeyspace/ui/common/model/ChangeMessage$Companion;

.field public static final KEY_PREF_ALREADY_COMPLETED:Ljava/lang/String; = "change_already_completed_pref"

.field public static final KEY_PREF_APPS_MESSAGE_ALREADY_COMPLETED:Ljava/lang/String; = "change_apps_message_already_completed_pref"

.field public static final KEY_PREF_RECEIVED_CHANGE_TO_SM:Ljava/lang/String; = "receive_change_to_sm_pref"

.field public static final PERMISSION_MESSAGE_CHANGED:Ljava/lang/String; = "com.samsung.android.launcher.permission.MESSAGE_CHANGED"

.field public static final POST_FIX_EASY:Ljava/lang/String; = "_easy"

.field private static final PRE_FIX_COVER:Ljava/lang/String; = "cover_"


# instance fields
.field private final containerDataRetriever:Lcom/honeyspace/ui/common/model/ContainerDataRetriever;

.field private final context:Landroid/content/Context;

.field private hotseatCompleted:Z

.field private final spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

.field private final tag:Ljava/lang/String;

.field private workspaceCompleted:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/honeyspace/ui/common/model/ChangeMessage$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/model/ChangeMessage$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/model/ChangeMessage;->Companion:Lcom/honeyspace/ui/common/model/ChangeMessage$Companion;

    new-instance v0, Landroid/content/ComponentName;

    sget-object v1, Lcom/honeyspace/sdk/ComponentConstants;->INSTANCE:Lcom/honeyspace/sdk/ComponentConstants;

    const-string v2, "Y29tLnNhbXN1bmcuYW5kcm9pZC5tZXNzYWdpbmc="

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/ComponentConstants;->getComponent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "Y29tLmFuZHJvaWQubW1zLnVpLkNvbnZlcnNhdGlvbkNvbXBvc2Vy"

    invoke-virtual {v1, v3}, Lcom/honeyspace/sdk/ComponentConstants;->getComponent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/model/ChangeMessage;->COMPONENT_NAME_SM:Ljava/lang/String;

    new-instance v0, Landroid/content/ComponentName;

    const-string v2, "Y29tLmdvb2dsZS5hbmRyb2lkLmFwcHMubWVzc2FnaW5n"

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/ComponentConstants;->getComponent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "Y29tLmdvb2dsZS5hbmRyb2lkLmFwcHMubWVzc2FnaW5nLnVpLkNvbnZlcnNhdGlvbkxpc3RBY3Rpdml0eQ=="

    invoke-virtual {v1, v3}, Lcom/honeyspace/sdk/ComponentConstants;->getComponent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/model/ChangeMessage;->COMPONENT_NAME_AM:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/ui/common/model/ContainerDataRetriever;)V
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

    const-string v0, "containerDataRetriever"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/ChangeMessage;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/model/ChangeMessage;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iput-object p3, p0, Lcom/honeyspace/ui/common/model/ChangeMessage;->containerDataRetriever:Lcom/honeyspace/ui/common/model/ContainerDataRetriever;

    const-string p1, "ChangeMessage"

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/ChangeMessage;->tag:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$getCOMPONENT_NAME_AM$cp()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/model/ChangeMessage;->COMPONENT_NAME_AM:Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$getCOMPONENT_NAME_SM$cp()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/model/ChangeMessage;->COMPONENT_NAME_SM:Ljava/lang/String;

    return-object v0
.end method

.method private final getAlreadyCompleted(ZLcom/honeyspace/sdk/database/field/DisplayType;)Z
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/model/ChangeMessage;->context:Landroid/content/Context;

    const-string v1, "com.sec.android.app.launcher.prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/model/ChangeMessage;->getKeyPref(ZLcom/honeyspace/sdk/database/field/DisplayType;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private final getAlreadyReceivedChangeToSM()Z
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/ChangeMessage;->context:Landroid/content/Context;

    const-string v0, "com.sec.android.app.launcher.prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "receive_change_to_sm_pref"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private final getKeyPref(ZLcom/honeyspace/sdk/database/field/DisplayType;)Ljava/lang/String;
    .locals 2

    if-eqz p1, :cond_0

    const-string p1, "change_apps_message_already_completed_pref"

    goto :goto_0

    :cond_0
    const-string p1, "change_already_completed_pref"

    :goto_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/model/ChangeMessage;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {p0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isEasySpace()Z

    move-result p0

    const-string v0, ""

    if-eqz p0, :cond_1

    const-string p0, "_easy"

    goto :goto_1

    :cond_1
    move-object p0, v0

    :goto_1
    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne p2, v1, :cond_2

    const-string v0, "cover_"

    :cond_2
    invoke-static {v0, p1, p0}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final needToChangeWorkspace(Lcom/honeyspace/sdk/database/field/DisplayType;)Z
    .locals 3

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/model/ChangeMessage;->hotseatCompleted:Z

    const/4 v1, 0x1

    if-nez v0, :cond_5

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/ChangeMessage;->containerDataRetriever:Lcom/honeyspace/ui/common/model/ContainerDataRetriever;

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/honeyspace/ui/common/model/ContainerDataRetriever;->getAppItemDataList(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object p0

    instance-of p1, p0, Ljava/util/Collection;

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    move p0, v0

    goto :goto_1

    :cond_1
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    sget-object v2, Lcom/honeyspace/ui/common/model/ChangeMessage;->COMPONENT_NAME_SM:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-ne p1, v1, :cond_3

    move p1, v1

    goto :goto_0

    :cond_3
    move p1, v0

    :goto_0
    if-eqz p1, :cond_2

    move p0, v1

    :goto_1
    if-eqz p0, :cond_4

    goto :goto_2

    :cond_4
    move v1, v0

    :cond_5
    :goto_2
    return v1
.end method


# virtual methods
.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/ChangeMessage;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final isGoogleFolder(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "title"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/ChangeMessage;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v0, Lcom/honeyspace/ui/common/R$string;->folder_google:I

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final isSamsungFolder(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "title"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/ChangeMessage;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v0, Lcom/honeyspace/ui/common/R$string;->folder_samsung:I

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final isSupportChangeToSM()Z
    .locals 1

    const-string p0, "TMB"

    invoke-static {}, Landroid/os/SemSystemProperties;->getSalesCode()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final needToChangeMessage(ZLcom/honeyspace/sdk/database/field/DisplayType;)Z
    .locals 3

    const-string v0, "displayType"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/model/ChangeMessage;->getAlreadyCompleted(ZLcom/honeyspace/sdk/database/field/DisplayType;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    sget-object v0, Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;->INSTANCE:Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;

    iget-object v2, p0, Lcom/honeyspace/ui/common/model/ChangeMessage;->context:Landroid/content/Context;

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;->isDefaultAM(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    invoke-direct {p0, p2}, Lcom/honeyspace/ui/common/model/ChangeMessage;->needToChangeWorkspace(Lcom/honeyspace/sdk/database/field/DisplayType;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/model/ChangeMessage;->saveCompletedSharedPref(ZLcom/honeyspace/sdk/database/field/DisplayType;)V

    :cond_2
    :goto_0
    return v1
.end method

.method public final needToChangeOnlyHotseatMessage()Z
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/model/ChangeMessage;->getAlreadyReceivedChangeToSM()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public final saveCompletedSharedPref(ZLcom/honeyspace/sdk/database/field/DisplayType;)V
    .locals 3

    const-string v0, "displayType"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/model/ChangeMessage;->context:Landroid/content/Context;

    const-string v1, "com.sec.android.app.launcher.prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/model/ChangeMessage;->getKeyPref(ZLcom/honeyspace/sdk/database/field/DisplayType;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x1

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final saveReceivedChangeToSMSharedPref()V
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/ChangeMessage;->context:Landroid/content/Context;

    const-string v0, "com.sec.android.app.launcher.prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "receive_change_to_sm_pref"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final setHotseatCompleted(Lcom/honeyspace/sdk/database/field/DisplayType;)V
    .locals 1

    const-string v0, "displayType"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/model/ChangeMessage;->workspaceCompleted:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/honeyspace/ui/common/model/ChangeMessage;->saveCompletedSharedPref(ZLcom/honeyspace/sdk/database/field/DisplayType;)V

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/model/ChangeMessage;->workspaceCompleted:Z

    return-void

    :cond_0
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/model/ChangeMessage;->hotseatCompleted:Z

    return-void
.end method

.method public final setWorkspaceCompleted(Lcom/honeyspace/sdk/database/field/DisplayType;)V
    .locals 1

    const-string v0, "displayType"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/model/ChangeMessage;->hotseatCompleted:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/honeyspace/ui/common/model/ChangeMessage;->saveCompletedSharedPref(ZLcom/honeyspace/sdk/database/field/DisplayType;)V

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/model/ChangeMessage;->hotseatCompleted:Z

    return-void

    :cond_0
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/model/ChangeMessage;->workspaceCompleted:Z

    return-void
.end method

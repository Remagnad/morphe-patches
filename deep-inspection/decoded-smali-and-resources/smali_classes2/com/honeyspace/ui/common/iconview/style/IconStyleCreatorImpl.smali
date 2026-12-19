.class public final Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/IconStyleCreator;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl$IconStyleCreatorImplModule;
    }
.end annotation


# instance fields
.field private final context:Landroid/content/Context;

.field public generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->context:Landroid/content/Context;

    const-string p1, "IconStyleImpl"

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->tag:Ljava/lang/String;

    return-void
.end method

.method private final getCoverSyncHelper()Lcom/honeyspace/common/utils/CoverSyncHelper;
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->getGeneratedComponentManager()Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    move-result-object p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager$DefaultImpls;->generatedComponent$default(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-class v0, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;->getCoverSyncHelper()Lcom/honeyspace/common/utils/CoverSyncHelper;

    move-result-object p0

    return-object p0
.end method

.method private final getHoneySpaceInfo()Lcom/honeyspace/common/di/HoneySpaceInfo;
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->getGeneratedComponentManager()Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    move-result-object p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager$DefaultImpls;->generatedComponent$default(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-class v0, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;->getHoneySpaceInfo()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object p0

    return-object p0
.end method

.method private final getIconStyleFactory()Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->getSpaceType()Lcom/honeyspace/common/di/HoneySpaceType;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/common/di/HoneySpaceType;->DEX_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    if-ne v0, v1, :cond_0

    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/DexIconStyleFactory;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->context:Landroid/content/Context;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/iconview/style/DexIconStyleFactory;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_TABLET_TYPE()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->context:Landroid/content/Context;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FLIP_TYPE()Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->context:Landroid/content/Context;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->getCoverSyncHelper()Lcom/honeyspace/common/utils/CoverSyncHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverMainSyncEnabled()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->isMainDisplay(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/FoldCoverMainSyncIconStyleFactory;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->context:Landroid/content/Context;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/iconview/style/FoldCoverMainSyncIconStyleFactory;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->isMainDisplay(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->context:Landroid/content/Context;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_4
    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->context:Landroid/content/Context;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_5
    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/PhoneIconStyleFactory;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->context:Landroid/content/Context;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/iconview/style/PhoneIconStyleFactory;-><init>(Landroid/content/Context;)V

    :goto_0
    return-object v0
.end method

.method private final getSpaceType()Lcom/honeyspace/common/di/HoneySpaceType;
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->getHoneySpaceInfo()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isDexSpace()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lcom/honeyspace/common/di/HoneySpaceType;->DEX_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->getHoneySpaceInfo()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isEasySpace()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object p0, Lcom/honeyspace/common/di/HoneySpaceType;->EASY_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->getHoneySpaceInfo()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result p0

    if-eqz p0, :cond_2

    sget-object p0, Lcom/honeyspace/common/di/HoneySpaceType;->HOME_ONLY_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    goto :goto_0

    :cond_2
    sget-object p0, Lcom/honeyspace/common/di/HoneySpaceType;->ONE_UI_HOME_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    :goto_0
    return-object p0
.end method


# virtual methods
.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getGeneratedComponentManager()Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "generatedComponentManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getHorizontalIconStyle(Landroid/graphics/Point;)Lcom/honeyspace/sdk/source/entity/IconStyle;
    .locals 1

    const-string v0, "grid"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->getIconStyleFactory()Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getHorizontalIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p0

    return-object p0
.end method

.method public getIconStyle(Landroid/graphics/Point;)Lcom/honeyspace/sdk/source/entity/IconStyle;
    .locals 3

    const-string v0, "grid"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->getSpaceType()Lcom/honeyspace/common/di/HoneySpaceType;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/common/di/HoneySpaceType;->DEX_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/DexIconStyleFactory;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->context:Landroid/content/Context;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/iconview/style/DexIconStyleFactory;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1, v2}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p0

    goto/16 :goto_0

    :cond_0
    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_TABLET_TYPE()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->context:Landroid/content/Context;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1, v2}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p0

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FLIP_TYPE()Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->context:Landroid/content/Context;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1, v2}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p0

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->getCoverSyncHelper()Lcom/honeyspace/common/utils/CoverSyncHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverMainSyncEnabled()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->isMainDisplay(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/FoldCoverMainSyncIconStyleFactory;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->context:Landroid/content/Context;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/iconview/style/FoldCoverMainSyncIconStyleFactory;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1, v2}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p0

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->isMainDisplay(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->context:Landroid/content/Context;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1, v2}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p0

    goto :goto_0

    :cond_4
    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->context:Landroid/content/Context;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1, v2}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p0

    goto :goto_0

    :cond_5
    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/PhoneIconStyleFactory;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->context:Landroid/content/Context;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/iconview/style/PhoneIconStyleFactory;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1, v2}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public getVerticalIconStyle(Landroid/graphics/Point;)Lcom/honeyspace/sdk/source/entity/IconStyle;
    .locals 1

    const-string v0, "grid"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->getIconStyleFactory()Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getVerticalIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p0

    return-object p0
.end method

.method public final setGeneratedComponentManager(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    return-void
.end method

.class public final Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle$Companion;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle$Companion;

.field private static final SCENE_TOP_MARGIN_SCALE_FOR_LABEL:F = 1.1f


# instance fields
.field private final bottomTaskCount:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

.field private final circularListGap:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

.field private final curveEffect:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

.field private final gridExtraLowGap:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

.field private final iconRatio:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

.field private final iconStartMargin:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

.field private final miniModeScale:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

.field private final miniModeTopMarginRatio:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

.field private final pageSideMargin:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

.field private final sceneScaleX:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

.field private final sceneScaleY:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

.field private final sceneStart:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

.field private final sceneTop:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

.field private final searchButtonGap:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

.field private final sideIconRatio:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

.field private final suggestedAppsGap:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

.field private final topTaskCount:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

.field private final uxPageSpacing:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->Companion:Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 6
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    sget v1, Lcom/honeyspace/ui/common/R$integer;->task_scene_scale_list_phone:I

    sget v2, Lcom/honeyspace/ui/common/R$integer;->task_scene_scale_list_tablet:I

    sget v3, Lcom/honeyspace/ui/common/R$integer;->task_scene_scale_list_fold_main:I

    sget v4, Lcom/honeyspace/ui/common/R$integer;->task_scene_scale_list_fold_cover:I

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(IIII)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->sceneScaleX:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    new-instance v0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(IIII)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->sceneScaleY:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    new-instance v0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    sget v1, Lcom/honeyspace/ui/common/R$integer;->task_scene_top_list_phone:I

    sget v2, Lcom/honeyspace/ui/common/R$integer;->task_scene_top_list_tablet:I

    sget v3, Lcom/honeyspace/ui/common/R$integer;->task_scene_top_list_fold_main:I

    sget v4, Lcom/honeyspace/ui/common/R$integer;->task_scene_top_list_fold_cover:I

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(IIII)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->sceneTop:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    new-instance v0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    sget v1, Lcom/honeyspace/ui/common/R$integer;->task_icon_ratio_list_phone:I

    sget v2, Lcom/honeyspace/ui/common/R$integer;->task_icon_ratio_list_tablet:I

    sget v3, Lcom/honeyspace/ui/common/R$integer;->task_icon_ratio_list_fold_main:I

    sget v4, Lcom/honeyspace/ui/common/R$integer;->task_icon_ratio_list_fold_cover:I

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(IIII)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->iconRatio:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    sget-object v0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->Companion:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo$Companion;->getDEFAULT_ZERO()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->iconStartMargin:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    new-instance v1, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    sget v2, Lcom/honeyspace/ui/common/R$integer;->task_scene_suggested_apps_gap_list_phone:I

    sget v3, Lcom/honeyspace/ui/common/R$integer;->task_scene_suggested_apps_gap_list_tablet:I

    sget v4, Lcom/honeyspace/ui/common/R$integer;->task_scene_suggested_apps_gap_list_fold_main:I

    sget v5, Lcom/honeyspace/ui/common/R$integer;->task_scene_suggested_apps_gap_list_fold_cover:I

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(IIII)V

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->suggestedAppsGap:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    new-instance v1, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    sget v2, Lcom/honeyspace/ui/common/R$integer;->page_spacing_list_phone:I

    sget v3, Lcom/honeyspace/ui/common/R$integer;->page_spacing_list_tablet:I

    sget v4, Lcom/honeyspace/ui/common/R$integer;->page_spacing_list_fold_main:I

    sget v5, Lcom/honeyspace/ui/common/R$integer;->page_spacing_list_fold_cover:I

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(IIII)V

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->uxPageSpacing:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    new-instance v1, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    sget v2, Lcom/honeyspace/ui/common/R$integer;->curve_effect_list_phone:I

    sget v3, Lcom/honeyspace/ui/common/R$integer;->curve_effect_list_tablet:I

    sget v4, Lcom/honeyspace/ui/common/R$integer;->curve_effect_list_fold_main:I

    sget v5, Lcom/honeyspace/ui/common/R$integer;->curve_effect_list_fold_cover:I

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(IIII)V

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->curveEffect:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo$Companion;->getDEFAULT_ZERO()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->pageSideMargin:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    new-instance v1, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    sget v2, Lcom/honeyspace/ui/common/R$integer;->side_icon_ratio_list_phone:I

    sget v3, Lcom/honeyspace/ui/common/R$integer;->side_icon_ratio_list_tablet:I

    sget v4, Lcom/honeyspace/ui/common/R$integer;->side_icon_ratio_list_fold_main:I

    sget v5, Lcom/honeyspace/ui/common/R$integer;->side_icon_ratio_list_fold_cover:I

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(IIII)V

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->sideIconRatio:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    new-instance v1, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    sget v2, Lcom/honeyspace/ui/common/R$integer;->mini_mode_scale_list_phone:I

    sget v3, Lcom/honeyspace/ui/common/R$integer;->mini_mode_scale_list_tablet:I

    sget v4, Lcom/honeyspace/ui/common/R$integer;->mini_mode_scale_list_fold_main:I

    sget v5, Lcom/honeyspace/ui/common/R$integer;->mini_mode_scale_list_fold_cover:I

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(IIII)V

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->miniModeScale:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    new-instance v1, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    sget v2, Lcom/honeyspace/ui/common/R$integer;->mini_mode_top_margin_ratio_list_phone:I

    sget v3, Lcom/honeyspace/ui/common/R$integer;->mini_mode_top_margin_ratio_list_tablet:I

    sget v4, Lcom/honeyspace/ui/common/R$integer;->mini_mode_top_margin_ratio_list_fold_main:I

    sget v5, Lcom/honeyspace/ui/common/R$integer;->mini_mode_top_margin_ratio_list_fold_cover:I

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(IIII)V

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->miniModeTopMarginRatio:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo$Companion;->getDEFAULT_ZERO()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->gridExtraLowGap:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    new-instance v1, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    sget v2, Lcom/honeyspace/ui/common/R$integer;->task_scene_search_button_gap_list_phone:I

    sget v3, Lcom/honeyspace/ui/common/R$integer;->task_scene_search_button_gap_list_tablet:I

    sget v4, Lcom/honeyspace/ui/common/R$integer;->task_scene_search_button_gap_list_fold_main:I

    sget v5, Lcom/honeyspace/ui/common/R$integer;->task_scene_search_button_gap_list_fold_cover:I

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(IIII)V

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->searchButtonGap:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo$Companion;->getDEFAULT_ZERO()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->sceneStart:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo$Companion;->getDEFAULT_ZERO()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->circularListGap:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo$Companion;->getDEFAULT_ZERO()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->topTaskCount:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo$Companion;->getDEFAULT_ZERO()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->bottomTaskCount:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-void
.end method


# virtual methods
.method public getBottomTaskCount()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->bottomTaskCount:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getCircularListGap()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->circularListGap:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getCurveEffect()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->curveEffect:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getGridExtraLowGap()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->gridExtraLowGap:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getIconGravity(Z)I
    .locals 1

    const p0, 0x800003

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p1, p0, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getFirst(ZLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public getIconRatio()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->iconRatio:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getIconStartMargin()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->iconStartMargin:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getMiniModeScale()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->miniModeScale:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getMiniModeTopMarginRatio()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->miniModeTopMarginRatio:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getPageSideMargin()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->pageSideMargin:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getPageSpacing(FFIF)I
    .locals 0

    int-to-float p0, p3

    mul-float/2addr p1, p0

    mul-float/2addr p2, p4

    const/4 p0, 0x2

    int-to-float p0, p0

    div-float/2addr p2, p0

    sub-float/2addr p1, p2

    float-to-int p0, p1

    return p0
.end method

.method public getSceneRadius(Landroid/content/res/Resources;)F
    .locals 0

    const-string p0, "res"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/android/systemui/shared/system/QuickStepContract;->supportsRoundedCornersOnWindows(Landroid/content/res/Resources;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget p0, Lcom/honeyspace/ui/common/R$dimen;->task_scene_corner_radius:I

    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p0

    goto :goto_0

    :cond_0
    sget p0, Lcom/honeyspace/ui/common/R$dimen;->task_scene_corner_radius_small:I

    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p0

    :goto_0
    return p0
.end method

.method public getSceneScaleX()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->sceneScaleX:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getSceneScaleY()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->sceneScaleY:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getSceneStart()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->sceneStart:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getSceneTop()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->sceneTop:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getSceneTopMargin(IZ)I
    .locals 1

    int-to-float p0, p1

    const v0, 0x3f8ccccd    # 1.1f

    mul-float/2addr p0, v0

    float-to-int p0, p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    div-int/lit8 p1, p1, 0x2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2, p0, p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getFirst(ZLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public getSearchButtonGap()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->searchButtonGap:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getSideIconRatio()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->sideIconRatio:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getSuggestedAppsGap()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->suggestedAppsGap:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getTopTaskCount()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->topTaskCount:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getUxPageSpacing()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;->uxPageSpacing:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    const-string p0, "ListStyle"

    return-object p0
.end method

.class public final Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle$Companion;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle$Companion;

.field private static final SCENE_TOP_MARGIN_SCALE:F = 1.2f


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

    new-instance v0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->Companion:Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 6
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    sget v1, Lcom/honeyspace/ui/common/R$integer;->task_scene_scale_stack_phone:I

    sget v2, Lcom/honeyspace/ui/common/R$integer;->task_scene_scale_stack_tablet:I

    sget v3, Lcom/honeyspace/ui/common/R$integer;->task_scene_scale_stack_fold_main:I

    sget v4, Lcom/honeyspace/ui/common/R$integer;->task_scene_scale_stack_fold_cover:I

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(IIII)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->sceneScaleX:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    new-instance v0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(IIII)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->sceneScaleY:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    new-instance v0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    sget v1, Lcom/honeyspace/ui/common/R$integer;->task_scene_top_stack_phone:I

    sget v2, Lcom/honeyspace/ui/common/R$integer;->task_scene_top_stack_tablet:I

    sget v3, Lcom/honeyspace/ui/common/R$integer;->task_scene_top_stack_fold_main:I

    sget v4, Lcom/honeyspace/ui/common/R$integer;->task_scene_top_stack_fold_cover:I

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(IIII)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->sceneTop:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    new-instance v0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    sget v1, Lcom/honeyspace/ui/common/R$integer;->task_icon_ratio_stack_phone:I

    sget v2, Lcom/honeyspace/ui/common/R$integer;->task_icon_ratio_stack_tablet:I

    sget v3, Lcom/honeyspace/ui/common/R$integer;->task_icon_ratio_stack_fold_main:I

    sget v4, Lcom/honeyspace/ui/common/R$integer;->task_icon_ratio_stack_fold_cover:I

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(IIII)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->iconRatio:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    new-instance v0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    sget v1, Lcom/honeyspace/ui/common/R$integer;->task_icon_start_margin_ratio_stack_phone:I

    sget v2, Lcom/honeyspace/ui/common/R$integer;->task_icon_start_margin_ratio_stack_tablet:I

    sget v3, Lcom/honeyspace/ui/common/R$integer;->task_icon_start_margin_ratio_stack_fold_main:I

    sget v4, Lcom/honeyspace/ui/common/R$integer;->task_icon_start_margin_ratio_stack_fold_cover:I

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(IIII)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->iconStartMargin:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    new-instance v0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    sget v1, Lcom/honeyspace/ui/common/R$integer;->task_scene_suggested_apps_gap_list_phone:I

    sget v2, Lcom/honeyspace/ui/common/R$integer;->task_scene_suggested_apps_gap_list_tablet:I

    sget v3, Lcom/honeyspace/ui/common/R$integer;->task_scene_suggested_apps_gap_list_fold_main:I

    sget v4, Lcom/honeyspace/ui/common/R$integer;->task_scene_suggested_apps_gap_list_fold_cover:I

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(IIII)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->suggestedAppsGap:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    new-instance v0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    sget v1, Lcom/honeyspace/ui/common/R$integer;->page_spacing_list_phone:I

    sget v2, Lcom/honeyspace/ui/common/R$integer;->page_spacing_list_tablet:I

    sget v3, Lcom/honeyspace/ui/common/R$integer;->page_spacing_list_fold_main:I

    sget v4, Lcom/honeyspace/ui/common/R$integer;->page_spacing_list_fold_cover:I

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(IIII)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->uxPageSpacing:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    new-instance v0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    sget v1, Lcom/honeyspace/ui/common/R$integer;->curve_effect_list_phone:I

    sget v2, Lcom/honeyspace/ui/common/R$integer;->curve_effect_list_tablet:I

    sget v3, Lcom/honeyspace/ui/common/R$integer;->curve_effect_list_fold_main:I

    sget v4, Lcom/honeyspace/ui/common/R$integer;->curve_effect_list_fold_cover:I

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(IIII)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->curveEffect:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    sget-object v0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->Companion:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo$Companion;->getDEFAULT_ZERO()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->pageSideMargin:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo$Companion;->getDEFAULT_ONE()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->sideIconRatio:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    new-instance v1, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    sget v2, Lcom/honeyspace/ui/common/R$integer;->mini_mode_scale_list_phone:I

    sget v3, Lcom/honeyspace/ui/common/R$integer;->mini_mode_scale_list_tablet:I

    sget v4, Lcom/honeyspace/ui/common/R$integer;->mini_mode_scale_list_fold_main:I

    sget v5, Lcom/honeyspace/ui/common/R$integer;->mini_mode_scale_list_fold_cover:I

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(IIII)V

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->miniModeScale:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    new-instance v1, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    sget v2, Lcom/honeyspace/ui/common/R$integer;->mini_mode_top_margin_ratio_stack_phone:I

    sget v3, Lcom/honeyspace/ui/common/R$integer;->mini_mode_top_margin_ratio_stack_tablet:I

    sget v4, Lcom/honeyspace/ui/common/R$integer;->mini_mode_top_margin_ratio_stack_fold_main:I

    sget v5, Lcom/honeyspace/ui/common/R$integer;->mini_mode_top_margin_ratio_stack_fold_cover:I

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(IIII)V

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->miniModeTopMarginRatio:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo$Companion;->getDEFAULT_ZERO()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->gridExtraLowGap:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    new-instance v1, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    sget v2, Lcom/honeyspace/ui/common/R$integer;->task_scene_search_button_gap_list_phone:I

    sget v3, Lcom/honeyspace/ui/common/R$integer;->task_scene_search_button_gap_list_tablet:I

    sget v4, Lcom/honeyspace/ui/common/R$integer;->task_scene_search_button_gap_list_fold_main:I

    sget v5, Lcom/honeyspace/ui/common/R$integer;->task_scene_search_button_gap_list_fold_cover:I

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(IIII)V

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->searchButtonGap:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo$Companion;->getDEFAULT_ZERO()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->sceneStart:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo$Companion;->getDEFAULT_ZERO()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->circularListGap:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo$Companion;->getDEFAULT_ZERO()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->topTaskCount:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo$Companion;->getDEFAULT_ZERO()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->bottomTaskCount:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-void
.end method


# virtual methods
.method public getBottomTaskCount()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->bottomTaskCount:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getCircularListGap()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->circularListGap:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getCurveEffect()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->curveEffect:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getGridExtraLowGap()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->gridExtraLowGap:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getIconGravity(Z)I
    .locals 0

    const p0, 0x800003

    return p0
.end method

.method public getIconRatio()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->iconRatio:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getIconStartMargin()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->iconStartMargin:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getMiniModeScale()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->miniModeScale:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getMiniModeTopMarginRatio()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->miniModeTopMarginRatio:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getPageSideMargin()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->pageSideMargin:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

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

    sget p0, Lcom/honeyspace/ui/common/R$dimen;->stack_task_scene_corner_radius:I

    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p0

    return p0
.end method

.method public getSceneScaleX()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->sceneScaleX:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getSceneScaleY()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->sceneScaleY:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getSceneStart()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->sceneStart:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getSceneTop()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->sceneTop:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getSceneTopMargin(IZ)I
    .locals 0

    int-to-float p0, p1

    const p1, 0x3f99999a    # 1.2f

    mul-float/2addr p0, p1

    float-to-int p0, p0

    return p0
.end method

.method public getSearchButtonGap()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->searchButtonGap:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getSideIconRatio()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->sideIconRatio:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getSuggestedAppsGap()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->suggestedAppsGap:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getTopTaskCount()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->topTaskCount:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public getUxPageSpacing()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;->uxPageSpacing:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    const-string p0, "StackStyle"

    return-object p0
.end method

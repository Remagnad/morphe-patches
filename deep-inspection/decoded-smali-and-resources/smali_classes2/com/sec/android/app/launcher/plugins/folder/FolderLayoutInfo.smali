.class public interface abstract Lcom/sec/android/app/launcher/plugins/folder/FolderLayoutInfo;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/sec/android/app/launcher/plugins/Plugin;
.implements Lcom/sec/android/app/launcher/plugins/folder/FolderControllable;


# annotations
.annotation runtime Lcom/sec/android/app/launcher/plugins/annotations/ProvidesInterface;
    action = "com.sec.android.app.launcher.action.PLUGIN_FOLDER_LAYOUT"
    version = 0x3
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/android/app/launcher/plugins/folder/FolderLayoutInfo$ProfileInfo;
    }
.end annotation


# static fields
.field public static final ACTION:Ljava/lang/String; = "com.sec.android.app.launcher.action.PLUGIN_FOLDER_LAYOUT"

.field public static final POPUP_FOLDER_DEFAULT_CORNER_RADIUS:I = 0x5a

.field public static final STYLE_DEFAULT:I = 0x0

.field public static final STYLE_DEFAULT_POPUP:I = 0x2

.field public static final STYLE_POPUP:I = 0x1

.field public static final VERSION:I = 0x3


# virtual methods
.method public abstract getAddBtnEndMargin()I
.end method

.method public abstract getCellGapX()I
.end method

.method public abstract getCellGapY()I
.end method

.method public abstract getColorBtnEndMargin()I
.end method

.method public abstract getColorBtnGap()I
.end method

.method public abstract getColorBtnSize()I
.end method

.method public getContainerHeight()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public getContainerLeftMargin()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getContainerSidePadding()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getContainerTopMargin()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getContainerTopPadding()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getContainerWidth()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public abstract getContentBgHeight()I
.end method

.method public abstract getContentBgTopMargin()I
.end method

.method public abstract getContentHeight()I
.end method

.method public abstract getContentSidePadding()I
.end method

.method public abstract getContentTopBottomPadding()I
.end method

.method public abstract getContentTopMargin()I
.end method

.method public abstract getContentWidth()I
.end method

.method public getCornerRadius()I
    .locals 0

    const/16 p0, 0x5a

    return p0
.end method

.method public abstract getGridX(Landroid/content/Context;)I
.end method

.method public abstract getGridY(Landroid/content/Context;)I
.end method

.method public abstract getHeaderHeight()I
.end method

.method public abstract getHeaderMarginTop()I
.end method

.method public abstract getHeaderWidth()I
.end method

.method public abstract getHeight()I
.end method

.method public abstract getIndicatorHeight()I
.end method

.method public abstract getIndicatorTopMargin()I
.end method

.method public abstract getOptionBarHeight()I
.end method

.method public abstract getOptionBarStartMargin()I
.end method

.method public abstract getOptionBarTopMargin()I
.end method

.method public abstract getOptionBarWidth()I
.end method

.method public getOverScrollWidthFactor()F
    .locals 0

    const p0, 0x3e4ccccd    # 0.2f

    return p0
.end method

.method public abstract getPaletteCancelBtnSize()I
.end method

.method public abstract getPaletteEndMargin()I
.end method

.method public abstract getPaletteSize()I
.end method

.method public abstract getPreviewSize()I
.end method

.method public abstract getPreviewStartMargin()I
.end method

.method public abstract getPreviewTopMargin()I
.end method

.method public abstract getReducedTitleFontSize()I
.end method

.method public getStyle()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public abstract getTitleFontSize()I
.end method

.method public abstract getTitleHeight()I
.end method

.method public abstract getTitleStartMargin()I
.end method

.method public abstract getTitleSuggestionHeight()I
.end method

.method public abstract getTitleSuggestionSidePadding()I
.end method

.method public abstract getTitleSuggestionTopMargin()I
.end method

.method public abstract getTitleTopMargin()I
.end method

.method public abstract getTitleWidth()I
.end method

.method public abstract getWidth()I
.end method

.method public hideBackgroundStateView()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public isDarkTheme()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public setup(Ljava/util/function/Consumer;Lcom/sec/android/app/launcher/plugins/folder/FolderLayoutInfo$ProfileInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lcom/sec/android/app/launcher/plugins/folder/FolderLayoutInfo$ProfileInfo;",
            ")V"
        }
    .end annotation

    return-void
.end method

.method public abstract setupContentBgLayout(Landroid/view/View;)V
.end method

.method public abstract setupContentLayout(Landroid/view/View;)V
.end method

.method public abstract setupHeaderLayout(Landroid/view/View;)V
.end method

.method public abstract setupIndicatorLayout(Landroid/view/View;)V
.end method

.method public abstract setupTitleLayout(Landroid/view/View;)V
.end method

.method public supportBackgroundBlur()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public supportContentBg()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public supportOptionBar()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public updateBackground(Landroid/view/View;I)V
    .locals 0

    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public abstract updateLayoutInfo(Landroid/content/Context;)V
.end method

.method public updateLayoutMargin(Landroid/view/ViewGroup;Landroid/view/View;I[FIZ)V
    .locals 0

    return-void
.end method

.method public updatePinEdgeSize(ZI)V
    .locals 0

    return-void
.end method

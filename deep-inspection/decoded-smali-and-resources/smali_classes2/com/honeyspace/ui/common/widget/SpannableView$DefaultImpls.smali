.class public final Lcom/honeyspace/ui/common/widget/SpannableView$DefaultImpls;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/widget/SpannableView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
.end annotation


# direct methods
.method public static getSmartSuggestionWidgetIds(Lcom/honeyspace/ui/common/widget/SpannableView;)Ljava/util/ArrayList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/widget/SpannableView;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public static isHorizontallyResizable(Lcom/honeyspace/ui/common/widget/SpannableView;I)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public static isVerticallyResizable(Lcom/honeyspace/ui/common/widget/SpannableView;I)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public static reinflateChildrenWidgets(Lcom/honeyspace/ui/common/widget/SpannableView;)V
    .locals 0

    return-void
.end method

.method public static setUpChildrenWidgetsForWallpaperPreview(Lcom/honeyspace/ui/common/widget/SpannableView;)V
    .locals 0

    return-void
.end method

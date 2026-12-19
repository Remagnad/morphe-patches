.class public Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DeepShortcutInfo"
.end annotation


# instance fields
.field private bottompadding:I

.field private height:I

.field private horizontalPadding:I

.field private textSize:F

.field private topPadding:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getBottompadding()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;->bottompadding:I

    return p0
.end method

.method public final getHeight()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;->height:I

    return p0
.end method

.method public final getHorizontalPadding()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;->horizontalPadding:I

    return p0
.end method

.method public final getTextSize()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;->textSize:F

    return p0
.end method

.method public final getTopPadding()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;->topPadding:I

    return p0
.end method

.method public final setBottompadding(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;->bottompadding:I

    return-void
.end method

.method public final setHeight(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;->height:I

    return-void
.end method

.method public final setHorizontalPadding(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;->horizontalPadding:I

    return-void
.end method

.method public final setTextSize(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;->textSize:F

    return-void
.end method

.method public final setTopPadding(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;->topPadding:I

    return-void
.end method

.method public updateInfo(Landroid/content/Context;II)V
    .locals 0

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

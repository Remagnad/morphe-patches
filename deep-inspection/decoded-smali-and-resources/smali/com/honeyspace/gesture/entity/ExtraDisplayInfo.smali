.class public final Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/entity/ExtraDisplayInfo$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/gesture/entity/ExtraDisplayInfo$Companion;

.field public static final EXTRA_DISPLAY_ID:I = 0x1


# instance fields
.field private final displayCutout:Landroid/view/DisplayCutout;

.field private final displayId:I

.field private final displaySize:Landroid/graphics/Point;

.field private final foldState:I

.field private final rotation:I


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->Companion:Lcom/honeyspace/gesture/entity/ExtraDisplayInfo$Companion;

    return-void
.end method

.method public constructor <init>(IILandroid/graphics/Point;Landroid/view/DisplayCutout;I)V
    .locals 1

    const-string v0, "displaySize"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->rotation:I

    iput p2, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->displayId:I

    iput-object p3, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->displaySize:Landroid/graphics/Point;

    iput-object p4, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->displayCutout:Landroid/view/DisplayCutout;

    iput p5, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->foldState:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;IILandroid/graphics/Point;Landroid/view/DisplayCutout;IILjava/lang/Object;)Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget p1, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->rotation:I

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget p2, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->displayId:I

    :cond_1
    move p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget-object p3, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->displaySize:Landroid/graphics/Point;

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget-object p4, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->displayCutout:Landroid/view/DisplayCutout;

    :cond_3
    move-object v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_4

    iget p5, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->foldState:I

    :cond_4
    move v2, p5

    move-object p2, p0

    move p3, p1

    move p4, p7

    move-object p5, v0

    move-object p6, v1

    move p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->copy(IILandroid/graphics/Point;Landroid/view/DisplayCutout;I)Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->rotation:I

    return p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->displayId:I

    return p0
.end method

.method public final component3()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->displaySize:Landroid/graphics/Point;

    return-object p0
.end method

.method public final component4()Landroid/view/DisplayCutout;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->displayCutout:Landroid/view/DisplayCutout;

    return-object p0
.end method

.method public final component5()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->foldState:I

    return p0
.end method

.method public final copy(IILandroid/graphics/Point;Landroid/view/DisplayCutout;I)Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;
    .locals 6

    const-string p0, "displaySize"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;-><init>(IILandroid/graphics/Point;Landroid/view/DisplayCutout;I)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    iget v1, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->rotation:I

    iget v3, p1, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->rotation:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->displayId:I

    iget v3, p1, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->displayId:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->displaySize:Landroid/graphics/Point;

    iget-object v3, p1, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->displaySize:Landroid/graphics/Point;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->displayCutout:Landroid/view/DisplayCutout;

    iget-object v3, p1, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->displayCutout:Landroid/view/DisplayCutout;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget p0, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->foldState:I

    iget p1, p1, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->foldState:I

    if-eq p0, p1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getDisplayCutout()Landroid/view/DisplayCutout;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->displayCutout:Landroid/view/DisplayCutout;

    return-object p0
.end method

.method public final getDisplayId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->displayId:I

    return p0
.end method

.method public final getDisplaySize()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->displaySize:Landroid/graphics/Point;

    return-object p0
.end method

.method public final getFoldState()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->foldState:I

    return p0
.end method

.method public final getRotation()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->rotation:I

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->rotation:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->displayId:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->displaySize:Landroid/graphics/Point;

    invoke-virtual {v1}, Landroid/graphics/Point;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->displayCutout:Landroid/view/DisplayCutout;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/view/DisplayCutout;->hashCode()I

    move-result v0

    :goto_0
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget p0, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->foldState:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr p0, v1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget v0, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->rotation:I

    iget v1, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->displayId:I

    iget-object v2, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->displaySize:Landroid/graphics/Point;

    iget-object v3, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->displayCutout:Landroid/view/DisplayCutout;

    iget p0, p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->foldState:I

    const-string v4, "ExtraDisplayInfo(rotation="

    const-string v5, ", displayId="

    const-string v6, ", displaySize="

    invoke-static {v4, v0, v5, v1, v6}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", displayCutout="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", foldState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-static {v0, p0, v1}, Lcom/honeyspace/ui/common/parser/a;->l(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

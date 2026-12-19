.class public final Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/drag/OutlineStyleProvider$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/drag/OutlineStyleProvider$Companion;

.field private static final INVALID_ID:I = -0x1


# instance fields
.field private final color:I

.field private final iconStyle:Lcom/honeyspace/sdk/source/entity/IconStyle;

.field private final isSpannable:Z

.field private final isTargetSizeNeeded:Z

.field private final resources:Landroid/content/res/Resources;

.field private final spanX:I

.field private final spanY:I


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->Companion:Lcom/honeyspace/ui/common/drag/OutlineStyleProvider$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/res/Resources;Lcom/honeyspace/sdk/source/entity/IconStyle;ZIILjava/lang/Integer;IZ)V
    .locals 1

    const-string v0, "resources"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->resources:Landroid/content/res/Resources;

    .line 3
    iput-object p2, p0, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->iconStyle:Lcom/honeyspace/sdk/source/entity/IconStyle;

    .line 4
    iput-boolean p3, p0, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->isSpannable:Z

    .line 5
    iput p4, p0, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->spanX:I

    .line 6
    iput p5, p0, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->spanY:I

    .line 7
    iput-boolean p8, p0, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->isTargetSizeNeeded:Z

    if-eqz p2, :cond_0

    .line 8
    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getTextColor()I

    move-result p1

    goto :goto_0

    :cond_0
    if-eqz p6, :cond_1

    invoke-virtual {p6}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_0

    :cond_1
    const/4 p2, -0x1

    const/4 p3, 0x0

    if-ne p7, p2, :cond_2

    .line 9
    sget p2, Lcom/honeyspace/ui/common/R$color;->home_title_color:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p1

    goto :goto_0

    .line 10
    :cond_2
    invoke-virtual {p1, p7, p3}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p1

    .line 11
    :goto_0
    iput p1, p0, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->color:I

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/res/Resources;Lcom/honeyspace/sdk/source/entity/IconStyle;ZIILjava/lang/Integer;IZILkotlin/jvm/internal/f;)V
    .locals 8

    move/from16 v0, p9

    and-int/lit8 v1, v0, 0x2

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move-object v1, v2

    goto :goto_0

    :cond_0
    move-object v1, p2

    :goto_0
    and-int/lit8 v3, v0, 0x4

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    move v3, v4

    goto :goto_1

    :cond_1
    move v3, p3

    :goto_1
    and-int/lit8 v5, v0, 0x8

    const/4 v6, 0x1

    if-eqz v5, :cond_2

    move v5, v6

    goto :goto_2

    :cond_2
    move v5, p4

    :goto_2
    and-int/lit8 v7, v0, 0x10

    if-eqz v7, :cond_3

    goto :goto_3

    :cond_3
    move v6, p5

    :goto_3
    and-int/lit8 v7, v0, 0x20

    if-eqz v7, :cond_4

    goto :goto_4

    :cond_4
    move-object v2, p6

    :goto_4
    and-int/lit8 v7, v0, 0x40

    if-eqz v7, :cond_5

    const/4 v7, -0x1

    goto :goto_5

    :cond_5
    move v7, p7

    :goto_5
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_6

    goto :goto_6

    :cond_6
    move/from16 v4, p8

    :goto_6
    move-object p2, p0

    move-object p3, p1

    move-object p4, v1

    move p5, v3

    move p6, v5

    move p7, v6

    move-object/from16 p8, v2

    move/from16 p9, v7

    move/from16 p10, v4

    .line 12
    invoke-direct/range {p2 .. p10}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;-><init>(Landroid/content/res/Resources;Lcom/honeyspace/sdk/source/entity/IconStyle;ZIILjava/lang/Integer;IZ)V

    return-void
.end method


# virtual methods
.method public final getColor()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->color:I

    return p0
.end method

.method public final getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->iconStyle:Lcom/honeyspace/sdk/source/entity/IconStyle;

    return-object p0
.end method

.method public final getResources()Landroid/content/res/Resources;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->resources:Landroid/content/res/Resources;

    return-object p0
.end method

.method public final getSpanX()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->spanX:I

    return p0
.end method

.method public final getSpanY()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->spanY:I

    return p0
.end method

.method public final isSpannable()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->isSpannable:Z

    return p0
.end method

.method public final isTargetSizeNeeded()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->isTargetSizeNeeded:Z

    return p0
.end method

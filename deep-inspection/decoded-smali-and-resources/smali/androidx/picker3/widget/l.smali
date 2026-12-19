.class public final Landroidx/picker3/widget/l;
.super Landroidx/customview/widget/b;
.source "SourceFile"


# instance fields
.field public final e:[Ljava/lang/String;

.field public final h:[Ljava/lang/Integer;

.field public final i:[Ljava/lang/Integer;

.field public final j:[Ljava/lang/Integer;

.field public final k:[[Ljava/lang/String;

.field public final l:Landroid/graphics/Rect;

.field public m:I

.field public n:I

.field public o:F

.field public p:F

.field public q:F

.field public r:F

.field public s:F

.field public t:F

.field public final synthetic u:Landroidx/picker3/widget/SeslColorSpectrumView;


# direct methods
.method public constructor <init>(Landroidx/picker3/widget/SeslColorSpectrumView;Landroid/view/View;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iput-object v1, v0, Landroidx/picker3/widget/l;->u:Landroidx/picker3/widget/SeslColorSpectrumView;

    move-object/from16 v2, p2

    invoke-direct {v0, v2}, Landroidx/customview/widget/b;-><init>(Landroid/view/View;)V

    const/16 v2, 0xe

    new-array v3, v2, [Ljava/lang/String;

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v5, 0x7f130300

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v6, 0x7f130301

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x1

    aput-object v4, v3, v6

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v7, 0x7f1302fc

    invoke-virtual {v4, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x2

    aput-object v4, v3, v7

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v8, 0x7f1302fd

    invoke-virtual {v4, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v8, 0x3

    aput-object v4, v3, v8

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v9, 0x7f130308

    invoke-virtual {v4, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v9, 0x4

    aput-object v4, v3, v9

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v10, 0x7f130309

    invoke-virtual {v4, v10}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v10, 0x5

    aput-object v4, v3, v10

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v11, 0x7f1302e9

    invoke-virtual {v4, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v11, 0x6

    aput-object v4, v3, v11

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v12, 0x7f1302e4

    invoke-virtual {v4, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v12, 0x7

    aput-object v4, v3, v12

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v13, 0x7f1302d6

    invoke-virtual {v4, v13}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v13, 0x8

    aput-object v4, v3, v13

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v14, 0x7f1302cb

    invoke-virtual {v4, v14}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v14, 0x9

    aput-object v4, v3, v14

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v15, 0x7f1302c9

    invoke-virtual {v4, v15}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v15, 0xa

    aput-object v4, v3, v15

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v15, 0x7f1302fe

    invoke-virtual {v4, v15}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v15, 0xb

    aput-object v4, v3, v15

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v15, 0x7f1302f8

    invoke-virtual {v4, v15}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v15, 0xc

    aput-object v4, v3, v15

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v15, 0x7f1302d4

    invoke-virtual {v4, v15}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v15, 0xd

    aput-object v4, v3, v15

    iput-object v3, v0, Landroidx/picker3/widget/l;->e:[Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Integer;

    const/16 v3, 0xf

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    const/16 v3, 0x1b

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v6

    const/16 v3, 0x2d

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v7

    const/16 v3, 0x36

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v8

    const/16 v3, 0x42

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v9

    const/16 v3, 0x54

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v10

    const/16 v3, 0x8a

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v11

    const/16 v3, 0xab

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v12

    const/16 v3, 0xbd

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v13

    const/16 v3, 0xd8

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v14

    const/16 v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v4, 0xa

    aput-object v3, v2, v4

    const/16 v3, 0x10e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v4, 0xb

    aput-object v3, v2, v4

    const/16 v3, 0x13e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v4, 0xc

    aput-object v3, v2, v4

    const/16 v3, 0x156

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v15

    iput-object v2, v0, Landroidx/picker3/widget/l;->h:[Ljava/lang/Integer;

    new-array v2, v10, [Ljava/lang/Integer;

    const/16 v3, 0x14

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v5

    const/16 v4, 0x28

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v2, v6

    const/16 v11, 0x3c

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v2, v7

    const/16 v11, 0x50

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v2, v8

    const/16 v11, 0x64

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v2, v9

    iput-object v2, v0, Landroidx/picker3/widget/l;->i:[Ljava/lang/Integer;

    new-array v2, v10, [Ljava/lang/Integer;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v6

    const/16 v3, 0x3c

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v7

    const/16 v3, 0x50

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v8

    const/16 v3, 0x64

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v9

    iput-object v2, v0, Landroidx/picker3/widget/l;->j:[Ljava/lang/Integer;

    new-array v2, v10, [[Ljava/lang/String;

    new-array v3, v10, [Ljava/lang/String;

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v11, 0x7f1302d7

    invoke-virtual {v4, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v12, 0x7f1302e7

    invoke-virtual {v4, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v6

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v12, 0x7f1302e6

    invoke-virtual {v4, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v7

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v13, 0x7f1302e8

    invoke-virtual {v4, v13}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v8

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    invoke-virtual {v4, v13}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v9

    aput-object v3, v2, v5

    new-array v3, v10, [Ljava/lang/String;

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    invoke-virtual {v4, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v14, 0x7f1302e7

    invoke-virtual {v4, v14}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v6

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    invoke-virtual {v4, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v7

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    invoke-virtual {v4, v13}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v8

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v13, 0x7f1302ec

    invoke-virtual {v4, v13}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v9

    aput-object v3, v2, v6

    new-array v3, v10, [Ljava/lang/String;

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    invoke-virtual {v4, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    invoke-virtual {v4, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v6

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    invoke-virtual {v4, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v7

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    invoke-virtual {v4, v13}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v8

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    invoke-virtual {v4, v13}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v9

    aput-object v3, v2, v7

    new-array v3, v10, [Ljava/lang/String;

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    invoke-virtual {v4, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    invoke-virtual {v4, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v6

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    invoke-virtual {v4, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v7

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v12, 0x7f1302eb

    invoke-virtual {v4, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v8

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    invoke-virtual {v4, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v9

    aput-object v3, v2, v8

    new-array v3, v10, [Ljava/lang/String;

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    invoke-virtual {v4, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    invoke-virtual {v4, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v6

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    invoke-virtual {v4, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v7

    iget-object v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    invoke-virtual {v4, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v8

    iget-object v1, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    invoke-virtual {v1, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v3, v9

    aput-object v3, v2, v9

    iput-object v2, v0, Landroidx/picker3/widget/l;->k:[[Ljava/lang/String;

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, v0, Landroidx/picker3/widget/l;->l:Landroid/graphics/Rect;

    return-void
.end method

.method public static d([Ljava/lang/Integer;I)I
    .locals 5

    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-gt v1, v0, :cond_1

    add-int v3, v1, v0

    div-int/lit8 v3, v3, 0x2

    aget-object v4, p0, v3

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-gt v4, p1, :cond_0

    add-int/lit8 v1, v3, 0x1

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v3, -0x1

    move v2, v3

    goto :goto_0

    :cond_1
    return v2
.end method


# virtual methods
.method public final e(I)Ljava/lang/StringBuilder;
    .locals 8

    invoke-virtual {p0, p1}, Landroidx/picker3/widget/l;->g(I)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget v0, p0, Landroidx/picker3/widget/l;->p:F

    float-to-int v0, v0

    iget v1, p0, Landroidx/picker3/widget/l;->q:F

    float-to-int v1, v1

    iget v2, p0, Landroidx/picker3/widget/l;->o:F

    float-to-int v2, v2

    iget v3, p0, Landroidx/picker3/widget/l;->r:F

    float-to-int v3, v3

    iget-object v4, p0, Landroidx/picker3/widget/l;->i:[Ljava/lang/Integer;

    invoke-static {v4, v2}, Landroidx/picker3/widget/l;->d([Ljava/lang/Integer;I)I

    move-result v4

    iget-object v5, p0, Landroidx/picker3/widget/l;->j:[Ljava/lang/Integer;

    invoke-static {v5, v3}, Landroidx/picker3/widget/l;->d([Ljava/lang/Integer;I)I

    move-result v3

    const/16 v5, 0x157

    iget-object v6, p0, Landroidx/picker3/widget/l;->u:Landroidx/picker3/widget/SeslColorSpectrumView;

    if-lt v0, v5, :cond_0

    iget-object v0, v6, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v5, 0x7f130300

    invoke-virtual {v0, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v5, p0, Landroidx/picker3/widget/l;->h:[Ljava/lang/Integer;

    invoke-static {v5, v0}, Landroidx/picker3/widget/l;->d([Ljava/lang/Integer;I)I

    move-result v0

    iget-object v5, p0, Landroidx/picker3/widget/l;->e:[Ljava/lang/String;

    aget-object v0, v5, v0

    :goto_0
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    iget-object p0, p0, Landroidx/picker3/widget/l;->k:[[Ljava/lang/String;

    aget-object p0, p0, v4

    aget-object p0, p0, v3

    const-string v3, " "

    if-eqz v1, :cond_7

    const/4 v4, 0x1

    if-ne v1, v4, :cond_1

    goto/16 :goto_1

    :cond_1
    const/16 v7, 0x5f

    if-lt v1, v7, :cond_2

    const/16 v7, 0x64

    if-gt v1, v7, :cond_2

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, v6, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v1, 0x7f130307

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_2

    :cond_2
    const/4 v7, 0x3

    if-gt v2, v7, :cond_5

    const/4 p0, 0x2

    if-lt v1, p0, :cond_3

    const/16 p0, 0x23

    if-gt v1, p0, :cond_3

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, v6, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v1, 0x7f1302db

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_2

    :cond_3
    const/16 p0, 0x24

    if-lt v1, p0, :cond_4

    const/16 p0, 0x50

    if-gt v1, p0, :cond_4

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, v6, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v1, 0x7f1302e5

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_2

    :cond_4
    const/16 p0, 0x51

    if-lt v1, p0, :cond_8

    const/16 p0, 0x62

    if-gt v1, p0, :cond_8

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, v6, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v1, 0x7f1302f0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_5
    if-le v2, v7, :cond_8

    iget-object v1, v6, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v2, 0x7f1302eb

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_6
    new-array v1, v4, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    invoke-static {p0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_7
    :goto_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, v6, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    const v1, 0x7f1302c8

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_8
    :goto_2
    return-object p1
.end method

.method public final f(FF)V
    .locals 4

    iget-object v0, p0, Landroidx/picker3/widget/l;->u:Landroidx/picker3/widget/SeslColorSpectrumView;

    iget-object v1, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->r:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-static {p1, v2, v1}, Lk9/c;->j(FFF)F

    move-result p1

    iput p1, p0, Landroidx/picker3/widget/l;->s:F

    iget-object p1, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->r:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    invoke-static {p2, v2, v1}, Lk9/c;->j(FFF)F

    move-result p2

    iput p2, p0, Landroidx/picker3/widget/l;->t:F

    iget v1, p0, Landroidx/picker3/widget/l;->s:F

    iget v3, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->A:I

    int-to-float v3, v3

    div-float v3, v1, v3

    float-to-int v3, v3

    iput v3, p0, Landroidx/picker3/widget/l;->m:I

    iget v3, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->z:I

    int-to-float v3, v3

    div-float/2addr p2, v3

    float-to-int p2, p2

    iput p2, p0, Landroidx/picker3/widget/l;->n:I

    iget p2, p1, Landroid/graphics/Rect;->left:I

    int-to-float p2, p2

    sub-float/2addr v1, p2

    iget p2, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->v:I

    int-to-float p2, p2

    add-float/2addr v1, p2

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p2

    int-to-float p2, p2

    div-float/2addr v1, p2

    const/high16 p2, 0x43960000    # 300.0f

    mul-float/2addr v1, p2

    iget p2, p0, Landroidx/picker3/widget/l;->t:F

    iget v3, p1, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    sub-float/2addr p2, v3

    iget v3, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->w:I

    int-to-float v3, v3

    add-float/2addr p2, v3

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p2, p1

    cmpg-float p1, v1, v2

    if-gez p1, :cond_0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    iput v2, p0, Landroidx/picker3/widget/l;->p:F

    iget p1, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->C:I

    int-to-float p1, p1

    iput p1, p0, Landroidx/picker3/widget/l;->r:F

    const/high16 v0, 0x3f800000    # 1.0f

    add-float/2addr v0, p2

    div-float/2addr p1, v0

    iput p1, p0, Landroidx/picker3/widget/l;->q:F

    const/high16 p1, 0x42c80000    # 100.0f

    mul-float/2addr p2, p1

    iput p2, p0, Landroidx/picker3/widget/l;->o:F

    return-void
.end method

.method public final g(I)V
    .locals 3

    rem-int/lit8 v0, p1, 0x1e

    iput v0, p0, Landroidx/picker3/widget/l;->m:I

    div-int/lit8 p1, p1, 0x1e

    iput p1, p0, Landroidx/picker3/widget/l;->n:I

    iget-object v1, p0, Landroidx/picker3/widget/l;->u:Landroidx/picker3/widget/SeslColorSpectrumView;

    iget v2, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->A:I

    mul-int/2addr v0, v2

    iget v1, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->z:I

    mul-int/2addr p1, v1

    int-to-float v0, v0

    int-to-float p1, p1

    invoke-virtual {p0, v0, p1}, Landroidx/picker3/widget/l;->f(FF)V

    return-void
.end method

.method public final getVirtualViewAt(FF)I
    .locals 2

    iget-object v0, p0, Landroidx/picker3/widget/l;->u:Landroidx/picker3/widget/SeslColorSpectrumView;

    iget v1, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->v:I

    int-to-float v1, v1

    sub-float/2addr p1, v1

    iget v0, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->w:I

    int-to-float v0, v0

    sub-float/2addr p2, v0

    invoke-virtual {p0, p1, p2}, Landroidx/picker3/widget/l;->f(FF)V

    iget p1, p0, Landroidx/picker3/widget/l;->m:I

    iget p0, p0, Landroidx/picker3/widget/l;->n:I

    mul-int/lit8 p0, p0, 0x1e

    add-int/2addr p0, p1

    return p0
.end method

.method public final getVisibleVirtualViews(Ljava/util/List;)V
    .locals 2

    const/4 p0, 0x0

    :goto_0
    const/16 v0, 0x2ee

    if-ge p0, v0, :cond_0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final onPerformActionForVirtualView(IILandroid/os/Bundle;)Z
    .locals 0

    const/16 p3, 0x10

    if-eq p2, p3, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Landroidx/picker3/widget/l;->g(I)V

    iget p1, p0, Landroidx/picker3/widget/l;->p:F

    iget p2, p0, Landroidx/picker3/widget/l;->o:F

    iget-object p0, p0, Landroidx/picker3/widget/l;->u:Landroidx/picker3/widget/SeslColorSpectrumView;

    iget-object p3, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->t:Landroidx/picker3/widget/i;

    if-eqz p3, :cond_1

    invoke-virtual {p3, p1, p2}, Landroidx/picker3/widget/i;->b(FF)V

    :cond_1
    iget-object p1, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->D:Landroidx/picker3/widget/l;

    iget p0, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->B:I

    const/4 p2, 0x1

    invoke-virtual {p1, p0, p2}, Landroidx/customview/widget/b;->sendEventForVirtualView(II)Z

    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public final onPopulateEventForVirtualView(ILandroid/view/accessibility/AccessibilityEvent;)V
    .locals 0

    invoke-virtual {p0, p1}, Landroidx/picker3/widget/l;->e(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/view/accessibility/AccessibilityRecord;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final onPopulateNodeForVirtualView(ILz0/g;)V
    .locals 11

    invoke-virtual {p0, p1}, Landroidx/picker3/widget/l;->g(I)V

    iget v0, p0, Landroidx/picker3/widget/l;->m:I

    iget-object v1, p0, Landroidx/picker3/widget/l;->u:Landroidx/picker3/widget/SeslColorSpectrumView;

    iget v2, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->A:I

    mul-int v3, v0, v2

    iget v4, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->v:I

    add-int/2addr v3, v4

    iget v5, p0, Landroidx/picker3/widget/l;->n:I

    iget v6, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->z:I

    mul-int v7, v5, v6

    int-to-float v7, v7

    const/high16 v8, 0x40900000    # 4.5f

    sub-float/2addr v7, v8

    iget v9, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->w:I

    int-to-float v9, v9

    add-float/2addr v7, v9

    float-to-int v7, v7

    const/4 v10, 0x1

    add-int/2addr v0, v10

    mul-int/2addr v0, v2

    add-int/2addr v0, v4

    add-int/2addr v5, v10

    mul-int/2addr v5, v6

    int-to-float v2, v5

    sub-float/2addr v2, v8

    add-float/2addr v2, v9

    float-to-int v2, v2

    iget-object v4, p0, Landroidx/picker3/widget/l;->l:Landroid/graphics/Rect;

    invoke-virtual {v4, v3, v7, v0, v2}, Landroid/graphics/Rect;->set(IIII)V

    invoke-virtual {p0, p1}, Landroidx/picker3/widget/l;->e(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p2, p0}, Lz0/g;->k(Ljava/lang/CharSequence;)V

    invoke-virtual {p2, v4}, Lz0/g;->f(Landroid/graphics/Rect;)V

    const/16 p0, 0x10

    invoke-virtual {p2, p0}, Lz0/g;->a(I)V

    iget p0, v1, Landroidx/picker3/widget/SeslColorSpectrumView;->B:I

    const/4 v0, -0x1

    if-eq p0, v0, :cond_0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x4

    invoke-virtual {p2, p0}, Lz0/g;->a(I)V

    invoke-virtual {p2, v10}, Lz0/g;->i(Z)V

    iget-object p0, p2, Lz0/g;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {p0, v10}, Landroid/view/accessibility/AccessibilityNodeInfo;->setSelected(Z)V

    :cond_0
    return-void
.end method

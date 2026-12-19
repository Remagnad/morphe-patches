.class public final Landroidx/picker/widget/d0;
.super Landroidx/customview/widget/b;
.source "SourceFile"


# static fields
.field public static final synthetic l:I


# instance fields
.field public final e:[[Ljava/lang/String;

.field public final h:Landroid/graphics/Rect;

.field public i:I

.field public j:I

.field public final synthetic k:Landroidx/picker/widget/SeslColorSwatchView;


# direct methods
.method public constructor <init>(Landroidx/picker/widget/SeslColorSwatchView;Landroid/view/View;)V
    .locals 9

    iput-object p1, p0, Landroidx/picker/widget/d0;->k:Landroidx/picker/widget/SeslColorSwatchView;

    invoke-direct {p0, p2}, Landroidx/customview/widget/b;-><init>(Landroid/view/View;)V

    const/16 p2, 0xb

    new-array p2, p2, [[Ljava/lang/String;

    const/4 v0, 0x5

    new-array v1, v0, [Ljava/lang/String;

    iget-object v2, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v3, 0x7f130307

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-object v2, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v4, 0x7f1302f0

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, v1, v4

    iget-object v2, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v5, 0x7f1302e5

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x2

    aput-object v2, v1, v5

    iget-object v2, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v6, 0x7f1302db

    invoke-virtual {v2, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x3

    aput-object v2, v1, v6

    iget-object v2, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v7, 0x7f1302c8

    invoke-virtual {v2, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x4

    aput-object v2, v1, v7

    aput-object v1, p2, v3

    new-array v1, v6, [Ljava/lang/String;

    iget-object v2, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v8, 0x7f1302f4

    invoke-virtual {v2, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    iget-object v2, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v8, 0x7f130300

    invoke-virtual {v2, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v4

    iget-object v2, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v8, 0x7f1302df

    invoke-virtual {v2, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v5

    aput-object v1, p2, v4

    new-array v1, v6, [Ljava/lang/String;

    iget-object v2, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v8, 0x7f1302f3

    invoke-virtual {v2, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    iget-object v2, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v8, 0x7f1302fc

    invoke-virtual {v2, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v4

    iget-object v2, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v8, 0x7f1302de

    invoke-virtual {v2, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v5

    aput-object v1, p2, v5

    new-array v1, v6, [Ljava/lang/String;

    iget-object v2, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v8, 0x7f1302f7

    invoke-virtual {v2, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    iget-object v2, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v8, 0x7f130308

    invoke-virtual {v2, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v4

    iget-object v2, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v8, 0x7f1302e2

    invoke-virtual {v2, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v5

    aput-object v1, p2, v6

    new-array v1, v6, [Ljava/lang/String;

    iget-object v2, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v8, 0x7f1302f1

    invoke-virtual {v2, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    iget-object v2, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v8, 0x7f1302e9

    invoke-virtual {v2, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v4

    iget-object v2, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v8, 0x7f1302dc

    invoke-virtual {v2, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v5

    aput-object v1, p2, v7

    new-array v1, v6, [Ljava/lang/String;

    iget-object v2, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v7, 0x7f1302f5

    invoke-virtual {v2, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    iget-object v2, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v7, 0x7f130304

    invoke-virtual {v2, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v4

    iget-object v2, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v7, 0x7f1302e0

    invoke-virtual {v2, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v5

    aput-object v1, p2, v0

    new-array v0, v6, [Ljava/lang/String;

    iget-object v1, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v2, 0x7f1302ef

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    iget-object v1, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v2, 0x7f1302d6

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    iget-object v1, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v2, 0x7f1302da

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v5

    const/4 v1, 0x6

    aput-object v0, p2, v1

    new-array v0, v6, [Ljava/lang/String;

    iget-object v1, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v2, 0x7f1302ed

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    iget-object v1, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v2, 0x7f1302c7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    iget-object v1, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v2, 0x7f1302d8

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v5

    const/4 v1, 0x7

    aput-object v0, p2, v1

    new-array v0, v6, [Ljava/lang/String;

    iget-object v1, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v2, 0x7f1302ee

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    iget-object v1, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v2, 0x7f1302c9

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    iget-object v1, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v2, 0x7f1302d9

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v5

    const/16 v1, 0x8

    aput-object v0, p2, v1

    new-array v0, v6, [Ljava/lang/String;

    iget-object v1, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v2, 0x7f1302f6

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    iget-object v1, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v2, 0x7f130306

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    iget-object v1, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v2, 0x7f1302e1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v5

    const/16 v1, 0x9

    aput-object v0, p2, v1

    new-array v0, v6, [Ljava/lang/String;

    iget-object v1, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v2, 0x7f1302f2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    iget-object v1, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v2, 0x7f1302f8

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    iget-object p1, p1, Landroidx/picker/widget/SeslColorSwatchView;->j:Landroid/content/res/Resources;

    const v1, 0x7f1302dd

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v5

    const/16 p1, 0xa

    aput-object v0, p2, p1

    iput-object p2, p0, Landroidx/picker/widget/d0;->e:[[Ljava/lang/String;

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Landroidx/picker/widget/d0;->h:Landroid/graphics/Rect;

    return-void
.end method


# virtual methods
.method public final d(I)Ljava/lang/StringBuilder;
    .locals 10

    rem-int/lit8 v0, p1, 0xb

    iput v0, p0, Landroidx/picker/widget/d0;->i:I

    div-int/lit8 p1, p1, 0xb

    iput p1, p0, Landroidx/picker/widget/d0;->j:I

    iget-object v1, p0, Landroidx/picker/widget/d0;->k:Landroidx/picker/widget/SeslColorSwatchView;

    iget-object v2, v1, Landroidx/picker/widget/SeslColorSwatchView;->t:[[Ljava/lang/StringBuilder;

    aget-object v0, v2, v0

    aget-object p1, v0, p1

    iget-object v0, v1, Landroidx/picker/widget/SeslColorSwatchView;->t:[[Ljava/lang/StringBuilder;

    if-nez p1, :cond_7

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Landroidx/picker/widget/d0;->i:I

    const/4 v3, 0x1

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x6

    const/4 v7, 0x3

    iget-object v8, p0, Landroidx/picker/widget/d0;->e:[[Ljava/lang/String;

    if-nez v2, :cond_4

    iget v9, p0, Landroidx/picker/widget/d0;->j:I

    if-nez v9, :cond_0

    aget-object v2, v8, v2

    aget-object v2, v2, v5

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    if-ge v9, v7, :cond_1

    aget-object v2, v8, v2

    aget-object v2, v2, v3

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    if-ge v9, v6, :cond_2

    aget-object v2, v8, v2

    aget-object v2, v2, v4

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_2
    const/16 v3, 0x9

    if-ge v9, v3, :cond_3

    aget-object v2, v8, v2

    aget-object v2, v2, v7

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_3
    aget-object v2, v8, v2

    const/4 v3, 0x4

    aget-object v2, v2, v3

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_4
    iget v9, p0, Landroidx/picker/widget/d0;->j:I

    if-ge v9, v7, :cond_5

    aget-object v2, v8, v2

    aget-object v2, v2, v5

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_5
    if-ge v9, v6, :cond_6

    aget-object v2, v8, v2

    aget-object v2, v2, v3

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_6
    aget-object v2, v8, v2

    aget-object v2, v2, v4

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    const-string v2, ", "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v1, Landroidx/picker/widget/SeslColorSwatchView;->s:[[I

    iget v2, p0, Landroidx/picker/widget/d0;->i:I

    aget-object v1, v1, v2

    iget v2, p0, Landroidx/picker/widget/d0;->j:I

    aget v1, v1, v2

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget v1, p0, Landroidx/picker/widget/d0;->i:I

    aget-object v1, v0, v1

    iget v2, p0, Landroidx/picker/widget/d0;->j:I

    aput-object p1, v1, v2

    :cond_7
    iget p1, p0, Landroidx/picker/widget/d0;->i:I

    aget-object p1, v0, p1

    iget p0, p0, Landroidx/picker/widget/d0;->j:I

    aget-object p0, p1, p0

    return-object p0
.end method

.method public final getVirtualViewAt(FF)I
    .locals 7

    iget-object v0, p0, Landroidx/picker/widget/d0;->k:Landroidx/picker/widget/SeslColorSwatchView;

    iget v1, v0, Landroidx/picker/widget/SeslColorSwatchView;->l:F

    const/high16 v2, 0x41300000    # 11.0f

    mul-float/2addr v2, v1

    const/high16 v3, 0x41200000    # 10.0f

    iget v0, v0, Landroidx/picker/widget/SeslColorSwatchView;->k:F

    mul-float/2addr v3, v0

    cmpl-float v4, p1, v2

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    if-ltz v4, :cond_0

    sub-float p1, v2, v5

    goto :goto_0

    :cond_0
    cmpg-float v2, p1, v6

    if-gez v2, :cond_1

    move p1, v6

    :cond_1
    :goto_0
    cmpl-float v2, p2, v3

    if-ltz v2, :cond_2

    sub-float p2, v3, v5

    goto :goto_1

    :cond_2
    cmpg-float v2, p2, v6

    if-gez v2, :cond_3

    move p2, v6

    :cond_3
    :goto_1
    div-float/2addr p1, v1

    float-to-int p1, p1

    iput p1, p0, Landroidx/picker/widget/d0;->i:I

    div-float/2addr p2, v0

    float-to-int p2, p2

    iput p2, p0, Landroidx/picker/widget/d0;->j:I

    mul-int/lit8 p2, p2, 0xb

    add-int/2addr p2, p1

    return p2
.end method

.method public final getVisibleVirtualViews(Ljava/util/List;)V
    .locals 2

    const/4 p0, 0x0

    :goto_0
    const/16 v0, 0x6e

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
    rem-int/lit8 p2, p1, 0xb

    iput p2, p0, Landroidx/picker/widget/d0;->i:I

    div-int/lit8 p1, p1, 0xb

    iput p1, p0, Landroidx/picker/widget/d0;->j:I

    iget-object p0, p0, Landroidx/picker/widget/d0;->k:Landroidx/picker/widget/SeslColorSwatchView;

    iget-object p3, p0, Landroidx/picker/widget/SeslColorSwatchView;->r:[[I

    aget-object p2, p3, p2

    aget p1, p2, p1

    iget-object p2, p0, Landroidx/picker/widget/SeslColorSwatchView;->e:Landroidx/picker/widget/f0;

    if-eqz p2, :cond_1

    iget-object p2, p2, Landroidx/picker/widget/f0;->e:Landroid/view/ViewGroup;

    check-cast p2, Landroidx/picker/widget/SeslColorPicker;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p3, p2, Landroidx/picker/widget/SeslColorPicker;->i:Landroidx/picker/widget/c0;

    invoke-virtual {p3, p1}, Landroidx/picker/widget/c0;->c(I)V

    invoke-virtual {p2}, Landroidx/picker/widget/SeslColorPicker;->d()V

    :cond_1
    iget-object p1, p0, Landroidx/picker/widget/SeslColorSwatchView;->q:Landroidx/picker/widget/d0;

    iget p0, p0, Landroidx/picker/widget/SeslColorSwatchView;->n:I

    const/4 p2, 0x1

    invoke-virtual {p1, p0, p2}, Landroidx/customview/widget/b;->sendEventForVirtualView(II)Z

    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public final onPopulateEventForVirtualView(ILandroid/view/accessibility/AccessibilityEvent;)V
    .locals 0

    invoke-virtual {p0, p1}, Landroidx/picker/widget/d0;->d(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/view/accessibility/AccessibilityRecord;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final onPopulateNodeForVirtualView(ILz0/g;)V
    .locals 9

    rem-int/lit8 v0, p1, 0xb

    iput v0, p0, Landroidx/picker/widget/d0;->i:I

    div-int/lit8 v1, p1, 0xb

    iput v1, p0, Landroidx/picker/widget/d0;->j:I

    int-to-float v2, v0

    iget-object v3, p0, Landroidx/picker/widget/d0;->k:Landroidx/picker/widget/SeslColorSwatchView;

    iget v4, v3, Landroidx/picker/widget/SeslColorSwatchView;->l:F

    mul-float/2addr v2, v4

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v2, v5

    float-to-int v2, v2

    int-to-float v6, v1

    iget v7, v3, Landroidx/picker/widget/SeslColorSwatchView;->k:F

    mul-float/2addr v6, v7

    add-float/2addr v6, v5

    float-to-int v6, v6

    const/4 v8, 0x1

    add-int/2addr v0, v8

    int-to-float v0, v0

    mul-float/2addr v0, v4

    add-float/2addr v0, v5

    float-to-int v0, v0

    add-int/2addr v1, v8

    int-to-float v1, v1

    mul-float/2addr v1, v7

    add-float/2addr v1, v5

    float-to-int v1, v1

    iget-object v4, p0, Landroidx/picker/widget/d0;->h:Landroid/graphics/Rect;

    invoke-virtual {v4, v2, v6, v0, v1}, Landroid/graphics/Rect;->set(IIII)V

    invoke-virtual {p0, p1}, Landroidx/picker/widget/d0;->d(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p2, p0}, Lz0/g;->k(Ljava/lang/CharSequence;)V

    invoke-virtual {p2, v4}, Lz0/g;->f(Landroid/graphics/Rect;)V

    const/16 p0, 0x10

    invoke-virtual {p2, p0}, Lz0/g;->a(I)V

    const-class p0, Landroid/widget/Button;

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Lz0/g;->h(Ljava/lang/CharSequence;)V

    iget p0, v3, Landroidx/picker/widget/SeslColorSwatchView;->n:I

    const/4 v0, -0x1

    if-eq p0, v0, :cond_0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x4

    invoke-virtual {p2, p0}, Lz0/g;->a(I)V

    invoke-virtual {p2, v8}, Lz0/g;->i(Z)V

    invoke-virtual {p2, v8}, Lz0/g;->g(Z)V

    iget-object p0, p2, Lz0/g;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {p0, v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->setChecked(Z)V

    :cond_0
    return-void
.end method

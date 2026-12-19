.class public Lu4/b1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/google/gson/internal/m;


# static fields
.field public static h:Lu4/b1;


# instance fields
.field public final synthetic e:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x17

    iput v0, p0, Lu4/b1;->e:I

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    .line 2
    iput p1, p0, Lu4/b1;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(II)V
    .locals 0

    iput p1, p0, Lu4/b1;->e:I

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    const/4 p1, 0x0

    .line 3
    invoke-direct {p0, p1}, Lu4/b1;-><init>(I)V

    return-void

    :pswitch_0
    const/16 p1, 0xa

    .line 4
    invoke-direct {p0, p1}, Lu4/b1;-><init>(I)V

    return-void

    :pswitch_1
    const/16 p1, 0x9

    .line 5
    invoke-direct {p0, p1}, Lu4/b1;-><init>(I)V

    return-void

    :pswitch_2
    const/16 p1, 0x8

    .line 6
    invoke-direct {p0, p1}, Lu4/b1;-><init>(I)V

    return-void

    :pswitch_3
    const/4 p1, 0x7

    .line 7
    invoke-direct {p0, p1}, Lu4/b1;-><init>(I)V

    return-void

    :pswitch_4
    const/4 p1, 0x6

    .line 8
    invoke-direct {p0, p1}, Lu4/b1;-><init>(I)V

    return-void

    :pswitch_5
    const/4 p1, 0x5

    .line 9
    invoke-direct {p0, p1}, Lu4/b1;-><init>(I)V

    return-void

    :pswitch_6
    const/4 p1, 0x4

    .line 10
    invoke-direct {p0, p1}, Lu4/b1;-><init>(I)V

    return-void

    :pswitch_7
    const/4 p1, 0x3

    .line 11
    invoke-direct {p0, p1}, Lu4/b1;-><init>(I)V

    return-void

    :pswitch_8
    const/4 p1, 0x2

    .line 12
    invoke-direct {p0, p1}, Lu4/b1;-><init>(I)V

    return-void

    :pswitch_9
    const/4 p1, 0x1

    .line 13
    invoke-direct {p0, p1}, Lu4/b1;-><init>(I)V

    return-void

    :pswitch_a
    const/16 p1, 0x1d

    .line 14
    invoke-direct {p0, p1}, Lu4/b1;-><init>(I)V

    return-void

    :pswitch_b
    const/16 p1, 0x1c

    .line 15
    invoke-direct {p0, p1}, Lu4/b1;-><init>(I)V

    return-void

    :pswitch_c
    const/16 p1, 0x1b

    .line 16
    invoke-direct {p0, p1}, Lu4/b1;-><init>(I)V

    return-void

    :pswitch_d
    const/16 p1, 0x1a

    .line 17
    invoke-direct {p0, p1}, Lu4/b1;-><init>(I)V

    return-void

    :pswitch_e
    const/16 p1, 0x19

    .line 18
    invoke-direct {p0, p1}, Lu4/b1;-><init>(I)V

    return-void

    :pswitch_f
    const/16 p1, 0x18

    .line 19
    invoke-direct {p0, p1}, Lu4/b1;-><init>(I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x18
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
    .end packed-switch
.end method

.method public static a(Lcom/google/android/material/tabs/TabLayout;Landroid/view/View;)Landroid/graphics/RectF;
    .locals 3

    if-nez p1, :cond_0

    new-instance p0, Landroid/graphics/RectF;

    invoke-direct {p0}, Landroid/graphics/RectF;-><init>()V

    return-object p0

    :cond_0
    iget-boolean p0, p0, Lcom/google/android/material/tabs/TabLayout;->F:Z

    if-nez p0, :cond_2

    instance-of p0, p1, Lz6/i;

    if-eqz p0, :cond_2

    check-cast p1, Lz6/i;

    invoke-virtual {p1}, Lz6/i;->getContentWidth()I

    move-result p0

    invoke-virtual {p1}, Lz6/i;->getContentHeight()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const/16 v2, 0x18

    invoke-static {v1, v2}, Lk9/a;->v(Landroid/content/Context;I)F

    move-result v1

    float-to-int v1, v1

    if-ge p0, v1, :cond_1

    move p0, v1

    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result v2

    add-int/2addr v2, v1

    div-int/lit8 v2, v2, 0x2

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result p1

    add-int/2addr p1, v1

    div-int/lit8 p1, p1, 0x2

    div-int/lit8 p0, p0, 0x2

    sub-int v1, v2, p0

    div-int/lit8 v0, v0, 0x2

    sub-int v0, p1, v0

    add-int/2addr p0, v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v2, p1

    new-instance p1, Landroid/graphics/RectF;

    int-to-float v1, v1

    int-to-float v0, v0

    int-to-float p0, p0

    int-to-float v2, v2

    invoke-direct {p1, v1, v0, p0, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p1

    :cond_2
    new-instance p0, Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result p1

    int-to-float p1, p1

    invoke-direct {p0, v0, v1, v2, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p0
.end method


# virtual methods
.method public final declared-synchronized b()Ld8/a;
    .locals 3

    monitor-enter p0

    :try_start_0
    sget-object v0, Ld8/a;->A:Ld8/a;

    if-nez v0, :cond_0

    new-instance v0, Ld8/a;

    new-instance v1, Le8/b;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Le8/b;-><init>(I)V

    invoke-direct {v0, v1}, Ld8/a;-><init>(Le8/b;)V

    sput-object v0, Ld8/a;->A:Ld8/a;

    :cond_0
    sget-object v0, Ld8/a;->A:Ld8/a;

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public c(Lcom/google/android/material/tabs/TabLayout;Landroid/view/View;Landroid/view/View;FLandroid/graphics/drawable/Drawable;)V
    .locals 0

    invoke-static {p1, p2}, Lu4/b1;->a(Lcom/google/android/material/tabs/TabLayout;Landroid/view/View;)Landroid/graphics/RectF;

    move-result-object p0

    invoke-static {p1, p3}, Lu4/b1;->a(Lcom/google/android/material/tabs/TabLayout;Landroid/view/View;)Landroid/graphics/RectF;

    move-result-object p1

    iget p2, p0, Landroid/graphics/RectF;->left:F

    float-to-int p2, p2

    iget p3, p1, Landroid/graphics/RectF;->left:F

    float-to-int p3, p3

    invoke-static {p4, p2, p3}, Le6/a;->b(FII)I

    move-result p2

    invoke-virtual {p5}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p3

    iget p3, p3, Landroid/graphics/Rect;->top:I

    iget p0, p0, Landroid/graphics/RectF;->right:F

    float-to-int p0, p0

    iget p1, p1, Landroid/graphics/RectF;->right:F

    float-to-int p1, p1

    invoke-static {p4, p0, p1}, Le6/a;->b(FII)I

    move-result p0

    invoke-virtual {p5}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p5, p2, p3, p0, p1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    return-void
.end method

.method public final e()Ljava/lang/Object;
    .locals 1

    iget p0, p0, Lu4/b1;->e:I

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    new-instance p0, Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    return-object p0

    :pswitch_1
    new-instance p0, Ljava/util/TreeMap;

    invoke-direct {p0}, Ljava/util/TreeMap;-><init>()V

    return-object p0

    :pswitch_2
    new-instance p0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    return-object p0

    :pswitch_3
    new-instance p0, Ljava/util/concurrent/ConcurrentSkipListMap;

    invoke-direct {p0}, Ljava/util/concurrent/ConcurrentSkipListMap;-><init>()V

    return-object p0

    :pswitch_4
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    :pswitch_5
    new-instance p0, Ljava/util/ArrayDeque;

    invoke-direct {p0}, Ljava/util/ArrayDeque;-><init>()V

    return-object p0

    :pswitch_6
    new-instance p0, Ljava/util/LinkedHashSet;

    invoke-direct {p0}, Ljava/util/LinkedHashSet;-><init>()V

    return-object p0

    :pswitch_7
    new-instance p0, Ljava/util/TreeSet;

    invoke-direct {p0}, Ljava/util/TreeSet;-><init>()V

    return-object p0

    :goto_0
    new-instance p0, Lcom/google/gson/internal/l;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/google/gson/internal/l;-><init>(Z)V

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0xe
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

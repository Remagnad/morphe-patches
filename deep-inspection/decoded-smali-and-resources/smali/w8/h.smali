.class public final Lw8/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lu0/c;
.implements Ldagger/hilt/android/internal/builders/ViewWithFragmentComponentBuilder;


# instance fields
.field public final synthetic e:I

.field public h:Ljava/lang/Object;

.field public i:Ljava/lang/Object;

.field public j:Ljava/lang/Object;

.field public k:Ljava/lang/Object;

.field public l:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/16 v0, 0xc

    iput v0, p0, Lw8/h;->e:I

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lw8/h;->l:Ljava/lang/Object;

    const-string v0, "GET"

    .line 12
    iput-object v0, p0, Lw8/h;->i:Ljava/lang/Object;

    .line 13
    new-instance v0, Lc4/c;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lc4/c;-><init>(I)V

    iput-object v0, p0, Lw8/h;->j:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/data/db/IconDB;)V
    .locals 2

    const/4 v0, 0x0

    iput v0, p0, Lw8/h;->e:I

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    new-instance v1, Loc/a;

    invoke-direct {v1}, Loc/a;-><init>()V

    iput-object v1, p0, Lw8/h;->j:Ljava/lang/Object;

    .line 6
    iput-object p1, p0, Lw8/h;->h:Ljava/lang/Object;

    .line 7
    new-instance v1, Lw8/e;

    invoke-direct {v1, p0, p1, v0}, Lw8/e;-><init>(Ljava/lang/Object;Lf3/d0;I)V

    iput-object v1, p0, Lw8/h;->i:Ljava/lang/Object;

    .line 8
    new-instance v1, Lw8/f;

    invoke-direct {v1, p1, v0}, Lw8/f;-><init>(Lcom/honeyspace/data/db/IconDB;I)V

    iput-object v1, p0, Lw8/h;->k:Ljava/lang/Object;

    .line 9
    new-instance v0, Lw8/f;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Lw8/f;-><init>(Lcom/honeyspace/data/db/IconDB;I)V

    iput-object v0, p0, Lw8/h;->l:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lgl/t;Lgl/k;Lgl/i;Lgl/l;)V
    .locals 1

    const/4 v0, 0x7

    iput v0, p0, Lw8/h;->e:I

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lw8/h;->h:Ljava/lang/Object;

    .line 25
    iput-object p2, p0, Lw8/h;->i:Ljava/lang/Object;

    .line 26
    iput-object p3, p0, Lw8/h;->j:Ljava/lang/Object;

    .line 27
    iput-object p4, p0, Lw8/h;->k:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lgl/t;Lgl/k;Lgl/i;Lgl/l;I)V
    .locals 0

    .line 1
    const/4 p5, 0x7

    iput p5, p0, Lw8/h;->e:I

    invoke-direct {p0, p1, p2, p3, p4}, Lw8/h;-><init>(Lgl/t;Lgl/k;Lgl/i;Lgl/l;)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 2
    iput p6, p0, Lw8/h;->e:I

    iput-object p1, p0, Lw8/h;->l:Ljava/lang/Object;

    iput-object p2, p0, Lw8/h;->h:Ljava/lang/Object;

    iput-object p3, p0, Lw8/h;->i:Ljava/lang/Object;

    iput-object p4, p0, Lw8/h;->j:Ljava/lang/Object;

    iput-object p5, p0, Lw8/h;->k:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V
    .locals 0

    .line 3
    iput p6, p0, Lw8/h;->e:I

    iput-object p1, p0, Lw8/h;->h:Ljava/lang/Object;

    iput-object p2, p0, Lw8/h;->i:Ljava/lang/Object;

    iput-object p3, p0, Lw8/h;->j:Ljava/lang/Object;

    iput-object p4, p0, Lw8/h;->k:Ljava/lang/Object;

    iput-object p5, p0, Lw8/h;->l:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lnn/y;)V
    .locals 2

    const/16 v0, 0xc

    iput v0, p0, Lw8/h;->e:I

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lw8/h;->l:Ljava/lang/Object;

    .line 16
    iget-object v0, p1, Lnn/y;->a:Lnn/p;

    iput-object v0, p0, Lw8/h;->h:Ljava/lang/Object;

    .line 17
    iget-object v0, p1, Lnn/y;->b:Ljava/lang/String;

    iput-object v0, p0, Lw8/h;->i:Ljava/lang/Object;

    .line 18
    iget-object v0, p1, Lnn/y;->d:Landroidx/activity/result/j;

    iput-object v0, p0, Lw8/h;->k:Ljava/lang/Object;

    .line 19
    iget-object v0, p1, Lnn/y;->e:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 20
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    goto :goto_0

    .line 21
    :cond_0
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1, v0}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    move-object v0, v1

    :goto_0
    iput-object v0, p0, Lw8/h;->l:Ljava/lang/Object;

    .line 22
    iget-object p1, p1, Lnn/y;->c:Lnn/o;

    invoke-virtual {p1}, Lnn/o;->e()Lc4/c;

    move-result-object p1

    iput-object p1, p0, Lw8/h;->j:Ljava/lang/Object;

    return-void
.end method

.method public static e(Landroid/view/LayoutInflater;)Lw8/h;
    .locals 10

    const/4 v0, 0x0

    const/4 v1, 0x0

    const v2, 0x7f0d000d

    invoke-virtual {p0, v2, v1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    const v0, 0x7f0a0065

    invoke-static {v0, p0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/Button;

    if-eqz v4, :cond_0

    const v0, 0x7f0a0067

    invoke-static {v0, p0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/widget/TextView;

    if-eqz v5, :cond_0

    const v0, 0x7f0a00fe

    invoke-static {v0, p0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/widget/Button;

    if-eqz v6, :cond_0

    const v0, 0x7f0a02b4

    invoke-static {v0, p0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroid/widget/LinearLayout;

    if-eqz v7, :cond_0

    new-instance v0, Lw8/h;

    move-object v3, p0

    check-cast v3, Landroid/widget/LinearLayout;

    const/16 v8, 0x8

    const/4 v9, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v9}, Lw8/h;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V

    return-object v0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static f(Landroid/view/LayoutInflater;)Lw8/h;
    .locals 10

    const/4 v0, 0x0

    const/4 v1, 0x0

    const v2, 0x7f0d00b9

    invoke-virtual {p0, v2, v1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    const v0, 0x7f0a0311

    invoke-static {v0, p0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/ScrollView;

    if-eqz v4, :cond_0

    const v0, 0x7f0a0312

    invoke-static {v0, p0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_0

    const v0, 0x7f0a0313

    invoke-static {v0, p0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroidx/appcompat/widget/SeslSwitchBar;

    if-eqz v6, :cond_0

    const v0, 0x7f0a0314

    invoke-static {v0, p0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroidx/appcompat/widget/Toolbar;

    if-eqz v7, :cond_0

    new-instance v0, Lw8/h;

    move-object v3, p0

    check-cast v3, Landroid/widget/LinearLayout;

    const/16 v8, 0xa

    const/4 v9, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v9}, Lw8/h;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V

    return-object v0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final a()Lnn/y;
    .locals 1

    iget-object v0, p0, Lw8/h;->h:Ljava/lang/Object;

    check-cast v0, Lnn/p;

    if-eqz v0, :cond_0

    new-instance v0, Lnn/y;

    invoke-direct {v0, p0}, Lnn/y;-><init>(Lw8/h;)V

    return-object v0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "url == null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final b()V
    .locals 3

    iget-object v0, p0, Lw8/h;->h:Ljava/lang/Object;

    check-cast v0, Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->b()V

    iget-object v0, p0, Lw8/h;->k:Ljava/lang/Object;

    check-cast v0, Lk/d;

    invoke-virtual {v0}, Lk/d;->c()Lk3/j;

    move-result-object v0

    iget-object v1, p0, Lw8/h;->h:Ljava/lang/Object;

    check-cast v1, Lf3/d0;

    invoke-virtual {v1}, Lf3/d0;->c()V

    :try_start_0
    invoke-interface {v0}, Lk3/j;->l()I

    iget-object v1, p0, Lw8/h;->h:Ljava/lang/Object;

    check-cast v1, Lf3/d0;

    invoke-virtual {v1}, Lf3/d0;->p()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v1, p0, Lw8/h;->h:Ljava/lang/Object;

    check-cast v1, Lf3/d0;

    invoke-virtual {v1}, Lf3/d0;->l()V

    iget-object p0, p0, Lw8/h;->k:Ljava/lang/Object;

    check-cast p0, Lk/d;

    invoke-virtual {p0, v0}, Lk/d;->h(Lk3/j;)V

    return-void

    :catchall_0
    move-exception v1

    iget-object v2, p0, Lw8/h;->h:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    invoke-virtual {v2}, Lf3/d0;->l()V

    iget-object p0, p0, Lw8/h;->k:Ljava/lang/Object;

    check-cast p0, Lk/d;

    invoke-virtual {p0, v0}, Lk/d;->h(Lk3/j;)V

    throw v1
.end method

.method public final build()Ldagger/hilt/android/components/ViewWithFragmentComponent;
    .locals 1

    iget-object p0, p0, Lw8/h;->l:Ljava/lang/Object;

    check-cast p0, Landroid/view/View;

    const-class v0, Landroid/view/View;

    invoke-static {p0, v0}, Ldagger/internal/Preconditions;->checkBuilderRequirement(Ljava/lang/Object;Ljava/lang/Class;)V

    new-instance p0, Lgl/u;

    invoke-direct {p0}, Lgl/u;-><init>()V

    return-object p0
.end method

.method public final c()Ljava/util/ArrayList;
    .locals 10

    const/4 v0, 0x0

    const-string v1, "SELECT * FROM denylist"

    invoke-static {v0, v1}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v0

    iget-object v1, p0, Lw8/h;->h:Ljava/lang/Object;

    check-cast v1, Lf3/d0;

    invoke-virtual {v1}, Lf3/d0;->b()V

    iget-object v1, p0, Lw8/h;->h:Ljava/lang/Object;

    check-cast v1, Lf3/d0;

    invoke-static {v1, v0}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v1

    :try_start_0
    const-string v2, "component_name"

    invoke-static {v1, v2}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    const-string v3, "icon"

    invoke-static {v1, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    const-string v4, "label"

    invoke-static {v1, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_0

    move-object v6, v7

    goto :goto_1

    :cond_0
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    :goto_1
    invoke-interface {v1, v3}, Landroid/database/Cursor;->isNull(I)Z

    move-result v8

    if-eqz v8, :cond_1

    move-object v8, v7

    goto :goto_2

    :cond_1
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v8

    :goto_2
    iget-object v9, p0, Lw8/h;->j:Ljava/lang/Object;

    check-cast v9, Loc/a;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v8}, Loc/a;->A([B)Landroid/graphics/Bitmap;

    move-result-object v8

    invoke-interface {v1, v4}, Landroid/database/Cursor;->isNull(I)Z

    move-result v9

    if-eqz v9, :cond_2

    goto :goto_3

    :cond_2
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    :goto_3
    new-instance v9, Lcom/honeyspace/sdk/database/entity/DenyIconData;

    invoke-direct {v9, v6, v8, v7}, Lcom/honeyspace/sdk/database/entity/DenyIconData;-><init>(Ljava/lang/String;Landroid/graphics/Bitmap;Ljava/lang/String;)V

    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_3
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v0}, Lf3/l0;->Z()V

    return-object v5

    :catchall_0
    move-exception p0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v0}, Lf3/l0;->Z()V

    throw p0
.end method

.method public final d()Landroid/widget/LinearLayout;
    .locals 1

    iget v0, p0, Lw8/h;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p0, p0, Lw8/h;->h:Ljava/lang/Object;

    check-cast p0, Landroid/widget/LinearLayout;

    return-object p0

    :goto_0
    iget-object p0, p0, Lw8/h;->h:Ljava/lang/Object;

    check-cast p0, Landroid/widget/LinearLayout;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_0
    .end packed-switch
.end method

.method public final g(Ljava/lang/String;Landroidx/activity/result/j;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "method "

    if-eqz p2, :cond_1

    invoke-static {p1}, Lgi/k;->L(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p2, " must not have a request body."

    invoke-static {v0, p1, p2}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    if-nez p2, :cond_5

    const-string v1, "POST"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "PUT"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "PATCH"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "PROPPATCH"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "REPORT"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    goto :goto_2

    :cond_3
    :goto_1
    const/4 v1, 0x1

    :goto_2
    if-nez v1, :cond_4

    goto :goto_3

    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p2, " must have a request body."

    invoke-static {v0, p1, p2}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    :goto_3
    iput-object p1, p0, Lw8/h;->i:Ljava/lang/Object;

    iput-object p2, p0, Lw8/h;->k:Ljava/lang/Object;

    return-void

    :cond_6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "method.length() == 0"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final h(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lw8/h;->j:Ljava/lang/Object;

    check-cast p0, Lc4/c;

    invoke-virtual {p0, p1}, Lc4/c;->c(Ljava/lang/String;)V

    return-void
.end method

.method public final i(Lnn/p;)V
    .locals 0

    if-eqz p1, :cond_0

    iput-object p1, p0, Lw8/h;->h:Ljava/lang/Object;

    return-void

    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "url == null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final onCancel()V
    .locals 2

    iget-object v0, p0, Lw8/h;->h:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->clearAnimation()V

    iget-object v0, p0, Lw8/h;->i:Ljava/lang/Object;

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lw8/h;->h:Ljava/lang/Object;

    check-cast v1, Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->endViewTransition(Landroid/view/View;)V

    iget-object v0, p0, Lw8/h;->j:Ljava/lang/Object;

    check-cast v0, Landroidx/fragment/app/j;

    invoke-virtual {v0}, Landroidx/fragment/app/k;->a()V

    const/4 v0, 0x2

    invoke-static {v0}, Landroidx/fragment/app/x0;->I(I)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Animation from operation "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lw8/h;->k:Ljava/lang/Object;

    check-cast p0, Landroidx/fragment/app/u1;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " has been cancelled."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "FragmentManager"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public final view(Landroid/view/View;)Ldagger/hilt/android/internal/builders/ViewWithFragmentComponentBuilder;
    .locals 0

    invoke-static {p1}, Ldagger/internal/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    iput-object p1, p0, Lw8/h;->l:Ljava/lang/Object;

    return-object p0
.end method

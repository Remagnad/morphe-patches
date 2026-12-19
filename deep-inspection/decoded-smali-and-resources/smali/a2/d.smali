.class public final synthetic La2/d;
.super Lkotlin/jvm/internal/j;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:I


# direct methods
.method public constructor <init>(ILq2/b;)V
    .locals 13

    iput p1, p0, La2/d;->e:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    const/4 v2, 0x2

    const-class v4, Lq2/b;

    const-string v5, "createCategoryViewData"

    const-string v6, "createCategoryViewData(Landroidx/picker/model/appdata/CategoryAppData;Ljava/util/List;)Landroidx/picker/model/viewdata/CategoryViewData;"

    move-object v1, p0

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v8, 0x2

    const-class v10, Lq2/b;

    const-string v11, "createCategoryViewData"

    const-string v12, "createCategoryViewData(Landroidx/picker/model/appdata/CategoryAppData;Ljava/util/List;)Landroidx/picker/model/viewdata/CategoryViewData;"

    move-object v7, p0

    move-object v9, p2

    invoke-direct/range {v7 .. v12}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v1, 0x2

    const-class v3, Lq2/b;

    const-string v4, "createCategoryViewData"

    const-string v5, "createCategoryViewData(Landroidx/picker/model/appdata/CategoryAppData;Ljava/util/List;)Landroidx/picker/model/viewdata/CategoryViewData;"

    move-object v0, p0

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    const/4 v7, 0x2

    const-class v9, Lq2/b;

    const-string v10, "createCategoryViewData"

    const-string v11, "createCategoryViewData(Landroidx/picker/model/appdata/CategoryAppData;Ljava/util/List;)Landroidx/picker/model/viewdata/CategoryViewData;"

    move-object v6, p0

    move-object v8, p2

    invoke-direct/range {v6 .. v11}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final a(Lo2/a;Ljava/util/List;)Lp2/e;
    .locals 3

    iget v0, p0, La2/d;->e:I

    const-string v1, "p1"

    const-string v2, "p0"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lq2/b;

    invoke-virtual {p0, p1, p2}, Lq2/b;->b(Lo2/a;Ljava/util/List;)Lp2/e;

    move-result-object p0

    return-object p0

    :pswitch_1
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lq2/b;

    invoke-virtual {p0, p1, p2}, Lq2/b;->b(Lo2/a;Ljava/util/List;)Lp2/e;

    move-result-object p0

    return-object p0

    :pswitch_2
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lq2/b;

    invoke-virtual {p0, p1, p2}, Lq2/b;->b(Lo2/a;Ljava/util/List;)Lp2/e;

    move-result-object p0

    return-object p0

    :goto_0
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lq2/b;

    invoke-virtual {p0, p1, p2}, Lq2/b;->b(Lo2/a;Ljava/util/List;)Lp2/e;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, La2/d;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Lo2/a;

    check-cast p2, Ljava/util/List;

    invoke-virtual {p0, p1, p2}, La2/d;->a(Lo2/a;Ljava/util/List;)Lp2/e;

    move-result-object p0

    return-object p0

    :pswitch_1
    check-cast p1, Lo2/a;

    check-cast p2, Ljava/util/List;

    invoke-virtual {p0, p1, p2}, La2/d;->a(Lo2/a;Ljava/util/List;)Lp2/e;

    move-result-object p0

    return-object p0

    :pswitch_2
    check-cast p1, Lo2/a;

    check-cast p2, Ljava/util/List;

    invoke-virtual {p0, p1, p2}, La2/d;->a(Lo2/a;Ljava/util/List;)Lp2/e;

    move-result-object p0

    return-object p0

    :goto_0
    check-cast p1, Lo2/a;

    check-cast p2, Ljava/util/List;

    invoke-virtual {p0, p1, p2}, La2/d;->a(Lo2/a;Ljava/util/List;)Lp2/e;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

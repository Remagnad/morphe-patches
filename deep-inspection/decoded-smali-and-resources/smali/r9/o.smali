.class public final synthetic Lr9/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p1, p0, Lr9/o;->a:I

    iput-object p2, p0, Lr9/o;->b:Ljava/lang/Object;

    iput-object p3, p0, Lr9/o;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 9

    iget v0, p0, Lr9/o;->a:I

    const-string v1, "this$0"

    iget-object v2, p0, Lr9/o;->c:Ljava/lang/Object;

    iget-object p0, p0, Lr9/o;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lba/e;

    check-cast v2, Ld9/x0;

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$this_with"

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "v.context"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lba/e;->b(Landroid/content/Context;)V

    iget-object p0, p0, Lba/e;->h:Landroid/graphics/Insets;

    invoke-virtual {v2, p0}, Ld9/x0;->c(Landroid/graphics/Insets;)V

    return-object p2

    :pswitch_1
    move-object v4, p0

    check-cast v4, Lr9/q;

    move-object v6, v2

    check-cast v6, Ld9/z0;

    invoke-static {v4, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p0, Lcom/honeyspace/ui/common/trace/TraceUtils;->INSTANCE:Lcom/honeyspace/ui/common/trace/TraceUtils;

    new-instance v0, Lr9/p;

    const/4 v8, 0x0

    move-object v3, v0

    move-object v5, p1

    move-object v7, p2

    invoke-direct/range {v3 .. v8}, Lr9/p;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const-string p1, "SearchUI applyWinInsets"

    invoke-virtual {p0, p1, v0}, Lcom/honeyspace/ui/common/trace/TraceUtils;->setTag(Ljava/lang/String;Lum/a;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowInsets;

    return-object p0

    :goto_0
    check-cast p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;

    check-cast v2, Landroid/view/ViewGroup;

    invoke-static {p0, v2, p1, p2}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->a(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

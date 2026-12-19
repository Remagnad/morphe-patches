.class public final synthetic Lie/w0;
.super Lkotlin/jvm/internal/j;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I


# direct methods
.method public constructor <init>(ILcom/honeyspace/common/log/LogTag;)V
    .locals 13

    iput p1, p0, Lie/w0;->e:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const/4 v2, 0x0

    const-class v4, Lie/x0;

    const-string v5, "showNotSupportedSplitScreenToast"

    const-string v6, "showNotSupportedSplitScreenToast()V"

    move-object v1, p0

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v8, 0x0

    const-class v10, Lie/q1;

    const-string v11, "onTaskViewAddComplete"

    const-string v12, "onTaskViewAddComplete()V"

    move-object v7, p0

    move-object v9, p2

    invoke-direct/range {v7 .. v12}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v1, 0x0

    const-class v3, Lie/q1;

    const-string v4, "onTaskViewEnterAnimReady"

    const-string v5, "onTaskViewEnterAnimReady()V"

    move-object v0, p0

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lie/w0;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-virtual {p0}, Lie/w0;->invoke()V

    return-object v0

    .line 2
    :pswitch_1
    invoke-virtual {p0}, Lie/w0;->invoke()V

    return-object v0

    .line 3
    :goto_0
    invoke-virtual {p0}, Lie/w0;->invoke()V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()V
    .locals 2

    iget v0, p0, Lie/w0;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 4
    :pswitch_0
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lie/q1;

    invoke-static {p0}, Lie/q1;->c(Lie/q1;)V

    return-void

    .line 5
    :pswitch_1
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lie/x0;

    .line 6
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    new-instance v0, Landroid/view/ContextThemeWrapper;

    const v1, 0x103012b

    iget-object p0, p0, Lie/x0;->e:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 8
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v1, 0x7f130079

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    .line 9
    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 10
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 11
    :goto_0
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lie/q1;

    invoke-static {p0}, Lie/q1;->b(Lie/q1;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

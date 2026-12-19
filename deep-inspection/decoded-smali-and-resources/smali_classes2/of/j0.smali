.class public final synthetic Lof/j0;
.super Lkotlin/jvm/internal/j;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I


# direct methods
.method public constructor <init>(ILjava/lang/Object;)V
    .locals 13

    iput p1, p0, Lof/j0;->e:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const/4 v2, 0x0

    const-class v4, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    const-string v5, "invalidate"

    const-string v6, "invalidate()V"

    move-object v1, p0

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v8, 0x0

    const-class v10, Lof/b5;

    const-string v11, "performPreShutdownTasks"

    const-string v12, "performPreShutdownTasks()V"

    move-object v7, p0

    move-object v9, p2

    invoke-direct/range {v7 .. v12}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v1, 0x0

    const-class v3, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    const-string v4, "invalidate"

    const-string v5, "invalidate()V"

    move-object v0, p0

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lof/j0;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-virtual {p0}, Lof/j0;->invoke()V

    return-object v0

    .line 2
    :pswitch_1
    invoke-virtual {p0}, Lof/j0;->invoke()V

    return-object v0

    .line 3
    :goto_0
    invoke-virtual {p0}, Lof/j0;->invoke()V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()V
    .locals 3

    iget v0, p0, Lof/j0;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 4
    :pswitch_0
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    .line 5
    :pswitch_1
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    .line 6
    :goto_0
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lof/b5;

    .line 7
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    sget-object v0, Lcom/honeyspace/ui/common/util/FileUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/FileUtils;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "widget"

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/ui/common/util/FileUtils;->getTargetDir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 9
    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/util/FileUtils;->deleteFileInDir(Ljava/io/File;)V

    .line 10
    sget-object v0, Lcom/honeyspace/ui/common/widget/WidgetPreferenceHelper;->INSTANCE:Lcom/honeyspace/ui/common/widget/WidgetPreferenceHelper;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/widget/WidgetPreferenceHelper;->saveCurrentOrientation(Landroid/content/Context;)V

    .line 11
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/widget/WidgetPreferenceHelper;->saveCurrentNightMode(Landroid/content/Context;)V

    .line 12
    iget-object p0, p0, Lof/b5;->H:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    if-eqz p0, :cond_6

    .line 13
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    move v0, v1

    :cond_0
    const/4 v1, 0x0

    .line 14
    invoke-static {v1, v0}, Lk9/c;->X0(II)Lan/c;

    move-result-object v0

    .line 15
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 16
    invoke-virtual {v0}, Lan/a;->u()Lan/b;

    move-result-object v0

    .line 17
    :goto_1
    iget-boolean v2, v0, Lan/b;->i:Z

    if-eqz v2, :cond_1

    .line 18
    invoke-virtual {v0}, Lnm/t;->a()I

    move-result v2

    .line 19
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 20
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 21
    :cond_1
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 22
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;

    if-eqz v2, :cond_2

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 23
    :cond_3
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;

    .line 24
    invoke-static {v0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v0

    .line 25
    sget-object v1, Lof/f1;->i:Lof/f1;

    invoke-static {v0, v1}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object v0

    .line 26
    new-instance v1, Lcn/f;

    invoke-direct {v1, v0}, Lcn/f;-><init>(Lcn/g;)V

    .line 27
    :cond_5
    invoke-virtual {v1}, Lcn/f;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {v1}, Lcn/f;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    .line 28
    invoke-static {v0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v0

    .line 29
    sget-object v2, Lof/f1;->j:Lof/f1;

    invoke-static {v0, v2}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object v0

    .line 30
    new-instance v2, Lcn/f;

    invoke-direct {v2, v0}, Lcn/f;-><init>(Lcn/g;)V

    .line 31
    :goto_3
    invoke-virtual {v2}, Lcn/f;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {v2}, Lcn/f;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    .line 32
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->captureWidgetView()V

    goto :goto_3

    :cond_6
    const-string p0, "workspaceFastRecyclerView"

    .line 33
    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_7
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

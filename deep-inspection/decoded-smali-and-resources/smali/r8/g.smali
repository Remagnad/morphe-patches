.class public final Lr8/g;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/g;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/common/log/LogTag;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/common/log/LogTag;Ljava/lang/Object;I)V
    .locals 0

    iput p3, p0, Lr8/g;->e:I

    iput-object p1, p0, Lr8/g;->h:Lcom/honeyspace/common/log/LogTag;

    iput-object p2, p0, Lr8/g;->i:Ljava/lang/Object;

    const/4 p1, 0x4

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/res/Resources;Lcom/honeyspace/sdk/HoneyBackground;FZ)V
    .locals 8

    iget v0, p0, Lr8/g;->e:I

    iget-object v1, p0, Lr8/g;->i:Ljava/lang/Object;

    iget-object p0, p0, Lr8/g;->h:Lcom/honeyspace/common/log/LogTag;

    const-string v2, "honeyBackground"

    const-string v3, "res"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lr8/n;

    invoke-virtual {p0}, Lr8/n;->b()Lcom/honeyspace/sdk/BackgroundManager;

    move-result-object v2

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreen;

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneyScreen;->getContextHash()I

    move-result v6

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v7, p4

    invoke-interface/range {v2 .. v7}, Lcom/honeyspace/sdk/BackgroundManager;->setProgress(Landroid/content/res/Resources;Lcom/honeyspace/sdk/HoneyBackground;FIZ)V

    return-void

    :goto_0
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lr8/n;

    invoke-virtual {p0}, Lr8/n;->b()Lcom/honeyspace/sdk/BackgroundManager;

    move-result-object v2

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreen;

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneyScreen;->getContextHash()I

    move-result v6

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v7, p4

    invoke-interface/range {v2 .. v7}, Lcom/honeyspace/sdk/BackgroundManager;->setProgress(Landroid/content/res/Resources;Lcom/honeyspace/sdk/HoneyBackground;FIZ)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 15

    move-object v0, p0

    sget-object v1, Lmm/n;->a:Lmm/n;

    iget v2, v0, Lr8/g;->e:I

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    move-object/from16 v2, p1

    check-cast v2, Landroid/content/res/Resources;

    move-object/from16 v3, p2

    check-cast v3, Lcom/honeyspace/sdk/HoneyBackground;

    move-object/from16 v4, p3

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    move-object/from16 v5, p4

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-virtual {p0, v2, v3, v4, v5}, Lr8/g;->a(Landroid/content/res/Resources;Lcom/honeyspace/sdk/HoneyBackground;FZ)V

    return-object v1

    :pswitch_1
    move-object/from16 v2, p1

    check-cast v2, Landroid/content/res/Resources;

    move-object/from16 v3, p2

    check-cast v3, Lcom/honeyspace/sdk/HoneyBackground;

    move-object/from16 v4, p3

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    move-object/from16 v5, p4

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-virtual {p0, v2, v3, v4, v5}, Lr8/g;->a(Landroid/content/res/Resources;Lcom/honeyspace/sdk/HoneyBackground;FZ)V

    return-object v1

    :goto_0
    move-object/from16 v2, p1

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v4

    move-object/from16 v5, p2

    check-cast v5, Landroid/content/Context;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v6

    move-object/from16 v2, p4

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v7

    const-string v2, "context"

    invoke-static {v5, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, Lr8/g;->h:Lcom/honeyspace/common/log/LogTag;

    check-cast v2, Lof/n2;

    iget-object v3, v2, Lof/n2;->m:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    iget-object v2, v2, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D1:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lgi/k;->j(Ljava/lang/Object;)V

    move-object v8, v2

    check-cast v8, Landroid/graphics/Point;

    iget-object v0, v0, Lr8/g;->i:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    instance-of v2, v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    const/4 v9, 0x0

    if-eqz v2, :cond_0

    check-cast v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    goto :goto_1

    :cond_0
    move-object v0, v9

    :goto_1
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->isSmartSuggestion()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    move-object v9, v0

    :cond_1
    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v13, 0x1c0

    const/4 v14, 0x0

    invoke-static/range {v3 .. v14}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->updateWidgetSizeRanges$default(Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;ILandroid/content/Context;IILandroid/graphics/Point;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;Landroid/graphics/Point;ILjava/lang/Object;)V

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

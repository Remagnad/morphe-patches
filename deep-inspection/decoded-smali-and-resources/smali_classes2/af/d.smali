.class public final synthetic Laf/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/common/log/LogTag;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/common/log/LogTag;Ljava/lang/Object;I)V
    .locals 0

    iput p3, p0, Laf/d;->e:I

    iput-object p1, p0, Laf/d;->h:Lcom/honeyspace/common/log/LogTag;

    iput-object p2, p0, Laf/d;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onFocusChange(Landroid/view/View;Z)V
    .locals 3

    iget p1, p0, Laf/d;->e:I

    iget-object v0, p0, Laf/d;->i:Ljava/lang/Object;

    iget-object p0, p0, Laf/d;->h:Lcom/honeyspace/common/log/LogTag;

    packed-switch p1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast p0, Laf/g;

    check-cast v0, Laf/e;

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "$holder"

    invoke-static {v0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    invoke-virtual {p0, v0}, Laf/g;->a(Laf/e;)V

    goto :goto_0

    :cond_0
    iget-object p0, v0, Laf/e;->e:Lxe/a;

    iget-object p1, p0, Lxe/a;->j:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lxe/a;->k:Landroidx/constraintlayout/widget/ConstraintLayout;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackgroundResource(I)V

    :goto_0
    return-void

    :goto_1
    check-cast p0, Lof/n2;

    check-cast v0, Llf/h0;

    const-string p1, ", "

    if-eqz p2, :cond_2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of p2, v0, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    if-eqz p2, :cond_4

    instance-of p2, v0, Llf/i0;

    if-eqz p2, :cond_4

    iget p2, v0, Llf/h0;->r:I

    invoke-virtual {p0, p2}, Lof/n2;->q(I)Lkf/k;

    move-result-object p2

    if-nez p2, :cond_1

    iget p2, v0, Llf/h0;->r:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "startWidgetFocusOutlineView failed pageId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_2

    :cond_1
    iget-object p0, p2, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    iget p1, v0, Llf/h0;->m:I

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->K(I)V

    goto :goto_2

    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of p2, v0, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    if-eqz p2, :cond_4

    instance-of p2, v0, Llf/i0;

    if-eqz p2, :cond_4

    iget p2, v0, Llf/h0;->r:I

    invoke-virtual {p0, p2}, Lof/n2;->q(I)Lkf/k;

    move-result-object p2

    if-nez p2, :cond_3

    iget p2, v0, Llf/h0;->r:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "clearWidgetFocusOutlineView failed pageId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    iget-object p0, p2, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "clearWidgetFocusOutline"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getWidgetFocusOutlineHolder()Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;->clearWidgetFocusOutlineIfExists()V

    :cond_4
    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

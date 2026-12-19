.class public final synthetic Lfd/e0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lw3/m;
.implements Lz6/k;


# instance fields
.field public final synthetic e:Lfd/v0;


# direct methods
.method public synthetic constructor <init>(Lfd/v0;)V
    .locals 0

    iput-object p1, p0, Lfd/e0;->e:Lfd/v0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;F)V
    .locals 1

    iget-object p0, p0, Lfd/e0;->e:Lfd/v0;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->o()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p2

    iget-boolean p0, p0, Lfd/v0;->w:Z

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    neg-float v0, v0

    :goto_0
    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationX(F)V

    return-void
.end method

.method public final b(Lz6/g;I)V
    .locals 4

    iget-object p0, p0, Lfd/e0;->e:Lfd/v0;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x1

    add-int/2addr p2, v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v3, 0x0

    aput-object p2, v1, v3

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object p0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->x:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    add-int/2addr p0, v2

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v1, v2

    const p0, 0x7f1300a9

    invoke-virtual {v0, p0, v1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, p1, Lz6/g;->d:Ljava/lang/CharSequence;

    iget-object p0, p1, Lz6/g;->h:Lz6/i;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lz6/i;->f()V

    :cond_0
    return-void
.end method

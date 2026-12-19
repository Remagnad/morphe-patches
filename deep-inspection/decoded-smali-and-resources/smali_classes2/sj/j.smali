.class public final Lsj/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:Lsj/l;


# direct methods
.method public constructor <init>(Lsj/l;)V
    .locals 0

    iput-object p1, p0, Lsj/j;->e:Lsj/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 6

    iget-object p0, p0, Lsj/j;->e:Lsj/l;

    iget-object v0, p0, Lsj/l;->l:Ln0/f;

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Lsj/l;->l:Ln0/f;

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    iget-object p0, p0, Lsj/l;->h:Ljava/util/ArrayList;

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lsj/k;

    iget-object p0, p0, Lsj/k;->a:Lyj/b;

    iget-object v1, v1, Ln0/f;->h:Ljava/lang/Object;

    check-cast v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    sget-boolean v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->L:Z

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v2, 0x7f0a03bb

    const-wide/16 v3, 0x12c

    const-string v5, "EG_115"

    if-ne p1, v2, :cond_0

    if-eqz p0, :cond_3

    invoke-virtual {v1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "EG_1118"

    iget-object v2, p0, Lyj/b;->n:Ljava/lang/String;

    invoke-static {p1, v5, v0, v2}, Lgi/k;->Q(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lyj/b;->o:Landroid/content/ComponentName;

    if-eqz p1, :cond_3

    iget-object v0, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->x:Lf/l;

    const/4 v2, -0x3

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->x:Lf/l;

    iget p0, p0, Lyj/b;->i:I

    const/4 v1, 0x0

    invoke-virtual {v0, v2, p0, v1, p1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_1

    :cond_0
    const v2, 0x7f0a011d

    if-eq p1, v2, :cond_1

    const v2, 0x7f0a01db

    if-eq p1, v2, :cond_1

    const v2, 0x7f0a03c7

    if-ne p1, v2, :cond_3

    :cond_1
    iget-object p1, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->x:Lf/l;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    iput-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v2, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->x:Lf/l;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->x:Lf/l;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->x:Lf/l;

    invoke-virtual {v0, p1, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_0

    :cond_2
    iget-object v0, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->x:Lf/l;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :goto_0
    invoke-virtual {v1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    iget-object p0, p0, Lyj/b;->n:Ljava/lang/String;

    const-string v0, "EG_1117"

    invoke-static {p1, v5, v0, p0}, Lgi/k;->Q(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_1
    return-void
.end method

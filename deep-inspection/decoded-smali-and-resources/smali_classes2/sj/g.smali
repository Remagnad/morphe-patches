.class public final synthetic Lsj/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;

.field public final synthetic i:Lsj/f;


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;Lsj/f;I)V
    .locals 0

    iput p3, p0, Lsj/g;->e:I

    iput-object p1, p0, Lsj/g;->h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;

    iput-object p2, p0, Lsj/g;->i:Lsj/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 5

    iget p1, p0, Lsj/g;->e:I

    const-string v0, "EG_115"

    iget-object v1, p0, Lsj/g;->i:Lsj/f;

    iget-object p0, p0, Lsj/g;->h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;->e:Lsj/h;

    if-eqz p1, :cond_0

    iget-object v1, v1, Lsj/f;->a:Ljava/lang/String;

    check-cast p1, Lsj/o;

    iget-object p1, p1, Lsj/o;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    iget-object p1, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->i:Landroidx/appcompat/widget/SearchView;

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v2}, Landroidx/appcompat/widget/SearchView;->u(Ljava/lang/String;Z)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "EG_1114"

    invoke-static {p0, v0, p1}, Lgi/k;->O(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    :goto_0
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;->e:Lsj/h;

    if-eqz p1, :cond_1

    check-cast p1, Lsj/o;

    iget-object v1, v1, Lsj/f;->a:Ljava/lang/String;

    const-string v2, "requestRemoveHistoryItem: "

    const-string v3, "Edge.PanelSearchActivity"

    invoke-static {v2, v1, v3}, Landroid/support/v4/media/e;->y(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p1, Lsj/o;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    iget-object v2, v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->G:Landroid/os/Handler;

    new-instance v3, Lie/c0;

    const/4 v4, 0x5

    invoke-direct {v3, v4, p1, v1}, Lie/c0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "EG_1128"

    invoke-static {p0, v0, p1}, Lgi/k;->O(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

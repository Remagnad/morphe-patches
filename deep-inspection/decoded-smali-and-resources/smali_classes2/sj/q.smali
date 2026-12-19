.class public final Lsj/q;
.super Landroid/os/AsyncTask;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p1, p0, Lsj/q;->a:I

    iput-object p2, p0, Lsj/q;->c:Ljava/lang/Object;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    iput-object p3, p0, Lsj/q;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final varargs a()Ljava/util/ArrayList;
    .locals 12

    iget v0, p0, Lsj/q;->a:I

    const/4 v1, 0x1

    iget-object v2, p0, Lsj/q;->b:Ljava/lang/Object;

    iget-object p0, p0, Lsj/q;->c:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_3

    :pswitch_0
    :try_start_0
    move-object v0, p0

    check-cast v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->l:Ltk/h;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ltk/h;->a(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    :goto_0
    check-cast p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Ltm/a;->k0(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Ltm/a;->I(Landroid/content/Context;I)Ljava/util/ArrayList;

    move-result-object p0

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_2

    :cond_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lyj/b;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ltk/d;

    iget-object v4, v1, Lyj/b;->k:Landroid/content/ComponentName;

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v3, Ltk/d;->d:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    :goto_2
    return-object v0

    :goto_3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->z:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Ltm/a;->k0(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v4

    const/4 v5, 0x2

    invoke-static {v4, v5}, Ltm/a;->I(Landroid/content/Context;I)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v1}, Ltm/a;->I(Landroid/content/Context;I)Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const-string v8, "Edge.PanelSearchActivity"

    if-eqz v7, :cond_5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lyj/b;

    sget-boolean v9, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->L:Z

    if-eqz v9, :cond_4

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "updateList selected "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Lyj/b;->a()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    iput-boolean v1, v7, Lyj/b;->q:Z

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_5
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_6
    :goto_5
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lyj/b;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_7
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_8

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lyj/b;

    invoke-virtual {v6}, Lyj/b;->a()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10}, Lyj/b;->a()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_7

    move v9, v1

    goto :goto_6

    :cond_8
    move v9, v7

    :goto_6
    if-nez v9, :cond_6

    sget-boolean v9, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->L:Z

    if-eqz v9, :cond_9

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "updateList available "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Lyj/b;->a()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    iput-boolean v7, v6, Lyj/b;->q:Z

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_a
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_b
    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lyj/b;

    iget-object v5, v4, Lyj/b;->n:Ljava/lang/String;

    if-nez v5, :cond_c

    goto :goto_7

    :cond_c
    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    move-object v8, v2

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_d

    invoke-static {v5}, Lgi/k;->a0(Ljava/lang/String;)Landroid/database/CharArrayBuffer;

    move-result-object v5

    invoke-static {v8}, Lt5/f;->a(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v6

    new-instance v8, Ljava/lang/String;

    iget-object v9, v5, Landroid/database/CharArrayBuffer;->data:[C

    iget v5, v5, Landroid/database/CharArrayBuffer;->sizeCopied:I

    invoke-direct {v8, v9, v7, v5}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v6, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_b

    :cond_d
    new-instance v5, Lsj/k;

    new-instance v6, Lik/g;

    invoke-direct {v6, v4}, Lik/g;-><init>(Lyj/b;)V

    invoke-direct {v5, v4, v6}, Lsj/k;-><init>(Lyj/b;Lik/g;)V

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_e
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->z:Ljava/util/ArrayList;

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final b(Ljava/util/ArrayList;)V
    .locals 7

    iget v0, p0, Lsj/q;->a:I

    iget-object v1, p0, Lsj/q;->b:Ljava/lang/Object;

    iget-object v2, p0, Lsj/q;->c:Ljava/lang/Object;

    const/4 v3, 0x0

    const/4 v4, 0x4

    const-string v5, "onPostExecute "

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "GalaxyAppsSearchTask"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    move-object p0, v2

    check-cast p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->v:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f0709a6

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    iput v5, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v5, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->v:Landroid/view/ViewGroup;

    invoke-virtual {v5, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->m:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->C:Landroid/widget/TextView;

    invoke-virtual {p0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    move-object p0, v2

    check-cast p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->v:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f0709a5

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    iput v5, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v5, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->v:Landroid/view/ViewGroup;

    invoke-virtual {v5, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->m:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0, v3}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    check-cast v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    iget-object p0, v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->E:Landroid/widget/ProgressBar;

    invoke-virtual {p0, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->n:Lsj/b;

    check-cast v1, Ljava/lang/String;

    iput-object v1, p0, Lsj/b;->j:Ljava/lang/String;

    iput-object p1, p0, Lsj/b;->h:Ljava/util/ArrayList;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    return-void

    :goto_1
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "InstalledSearchTask"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_1

    move-object p0, v2

    check-cast p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->u:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f0709b0

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    iput v5, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v5, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->u:Landroid/view/ViewGroup;

    invoke-virtual {v5, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->B:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->o:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    :cond_1
    move-object p0, v2

    check-cast p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->u:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f0709af

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    iput v5, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v5, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->u:Landroid/view/ViewGroup;

    invoke-virtual {v5, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->o:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->B:Landroid/widget/TextView;

    invoke-virtual {p0, v4}, Landroid/view/View;->setVisibility(I)V

    :goto_2
    check-cast v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    iget-object p0, v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->D:Landroid/widget/ProgressBar;

    invoke-virtual {p0, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->p:Lsj/l;

    check-cast v1, Ljava/lang/String;

    iput-object v1, p0, Lsj/l;->m:Ljava/lang/String;

    iput-object p1, p0, Lsj/l;->h:Ljava/util/ArrayList;

    iget-object p1, v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->z:Ljava/util/ArrayList;

    iput-object p1, p0, Lsj/l;->i:Ljava/util/List;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, Lsj/q;->a:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0}, Lsj/q;->a()Ljava/util/ArrayList;

    move-result-object p0

    return-object p0

    :pswitch_1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0}, Lsj/q;->a()Ljava/util/ArrayList;

    move-result-object p0

    return-object p0

    :goto_0
    check-cast p1, [Ljava/lang/Void;

    iget-object p1, p0, Lsj/q;->b:Ljava/lang/Object;

    iget-object p0, p0, Lsj/q;->c:Ljava/lang/Object;

    :try_start_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    move-object v1, p0

    check-cast v1, Lwk/n;

    move-object v2, p1

    check-cast v2, Landroid/content/Context;

    invoke-static {v1, v2, v0}, Lwk/n;->b(Lwk/n;Landroid/content/Context;Landroid/os/Bundle;)V

    move-object v1, p0

    check-cast v1, Lwk/n;

    move-object v2, p1

    check-cast v2, Landroid/content/Context;

    invoke-static {v1, v2, v0}, Lwk/n;->c(Lwk/n;Landroid/content/Context;Landroid/os/Bundle;)V

    check-cast p0, Lwk/n;

    check-cast p1, Landroid/content/Context;

    invoke-static {p0, p1, v0}, Lwk/n;->a(Lwk/n;Landroid/content/Context;Landroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "StatusLoggingTask.doInBackground() : "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Edge.CocktailBarSAManager"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    const/4 p0, 0x0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onCancelled()V
    .locals 3

    iget v0, p0, Lsj/q;->a:I

    iget-object v1, p0, Lsj/q;->c:Ljava/lang/Object;

    const-string v2, "onCancelled"

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    return-void

    :pswitch_0
    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    const-string p0, "InstalledSearchTask"

    invoke-static {p0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    check-cast v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    iget-object p0, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->p:Lsj/l;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lsj/l;->h:Ljava/util/ArrayList;

    iget-object p0, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->p:Lsj/l;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    return-void

    :pswitch_1
    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    const-string p0, "GalaxyAppsSearchTask"

    invoke-static {p0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    check-cast v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    iget-object p0, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->n:Lsj/b;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lsj/b;->h:Ljava/util/ArrayList;

    iget-object p0, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->n:Lsj/b;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 1

    iget v0, p0, Lsj/q;->a:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    return-void

    :pswitch_0
    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Lsj/q;->b(Ljava/util/ArrayList;)V

    return-void

    :pswitch_1
    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Lsj/q;->b(Ljava/util/ArrayList;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onPreExecute()V
    .locals 4

    iget v0, p0, Lsj/q;->a:I

    const/4 v1, 0x0

    iget-object v2, p0, Lsj/q;->c:Ljava/lang/Object;

    const-string v3, "onPreExecute"

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    return-void

    :pswitch_0
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    const-string p0, "InstalledSearchTask"

    invoke-static {p0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    check-cast v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    iget-object p0, v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->p:Lsj/l;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lsj/l;->h:Ljava/util/ArrayList;

    iget-object p0, v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->p:Lsj/l;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    iget-object p0, v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->D:Landroid/widget/ProgressBar;

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :pswitch_1
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    const-string v0, "GalaxyAppsSearchTask"

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    check-cast v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    invoke-virtual {v2}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ltm/a;->V(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lsj/q;->onCancelled()V

    :cond_0
    iget-object p0, v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->n:Lsj/b;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lsj/b;->h:Ljava/util/ArrayList;

    iget-object p0, v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->n:Lsj/b;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    iget-object p0, v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->E:Landroid/widget/ProgressBar;

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->C:Landroid/widget/TextView;

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

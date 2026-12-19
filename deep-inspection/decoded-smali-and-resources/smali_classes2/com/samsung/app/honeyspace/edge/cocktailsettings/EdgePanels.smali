.class public Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;
.super Landroidx/appcompat/app/a;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnKeyListener;
.implements Landroid/view/View$OnLongClickListener;


# static fields
.field public static final A:Z

.field public static B:Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;


# instance fields
.field public e:Ltj/a;

.field public h:Landroidx/recyclerview/widget/RecyclerView;

.field public i:Landroidx/recyclerview/widget/LinearLayoutManager;

.field public j:Z

.field public k:Landroid/widget/Button;

.field public l:Lf/l;

.field public m:Landroid/view/MenuItem;

.field public n:Landroid/view/MenuItem;

.field public o:Landroid/view/MenuItem;

.field public p:Landroid/view/MenuItem;

.field public q:Z

.field public r:Lmd/h;

.field public s:I

.field public t:I

.field public u:Landroid/app/AlertDialog;

.field public v:Landroid/app/AlertDialog;

.field public w:Ltk/c;

.field public x:Landroid/widget/Toast;

.field public y:Ljava/util/ArrayList;

.field public final z:[Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lhi/a;->P0()Z

    move-result v0

    sput-boolean v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->A:Z

    const/4 v0, 0x0

    sput-object v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->B:Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Landroidx/appcompat/app/a;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->q:Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->y:Ljava/util/ArrayList;

    const-string v0, "android.permission.READ_MEDIA_IMAGES"

    const-string v1, "android.permission.READ_MEDIA_VIDEO"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->z:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final h()Z
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    invoke-virtual {v0}, Ltj/a;->getItemCount()I

    move-result v0

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Ltm/a;->k0(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    const/4 v1, 0x1

    invoke-static {p0, v1}, Ltm/a;->I(Landroid/content/Context;I)Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-eq v0, p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public final i()V
    .locals 3

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    sget-boolean v1, Lxj/a;->b:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->w:Ltk/c;

    invoke-virtual {v1}, Ltk/c;->c()Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Lzh/a;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p0, v0}, Lzh/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p0, v1}, Lk9/c;->Z(Landroid/content/Context;Lhk/o;)Landroid/app/AlertDialog;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    goto :goto_0

    :cond_0
    invoke-static {p0, v0}, Lhi/a;->s0(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_0

    :cond_1
    invoke-static {p0, v0}, Lhi/a;->s0(Landroid/content/Context;Landroid/content/Intent;)V

    :cond_2
    :goto_0
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "EG_111"

    const-string v1, "EG_1110"

    invoke-static {p0, v0, v1}, Lgi/k;->O(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final j(I)V
    .locals 7

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->j:Z

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    iget-object v0, v0, Ltj/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lyj/b;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    invoke-virtual {v1}, Ltj/a;->a()I

    move-result v1

    const/4 v2, 0x1

    if-gt v1, v2, :cond_0

    iget-boolean v1, v0, Lyj/b;->q:Z

    if-eqz v1, :cond_0

    const-string p0, "Edge.EdgePanels"

    const-string p1, "setEdgePanelChecked : checked count is 1 or less"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    iget-boolean v1, v0, Lyj/b;->q:Z

    xor-int/2addr v1, v2

    iput-boolean v1, v0, Lyj/b;->q:Z

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    invoke-virtual {v1}, Ltj/a;->a()I

    move-result v1

    const/16 v4, 0xa

    if-le v1, v4, :cond_2

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v3

    const v6, 0x7f110006

    invoke-virtual {v1, v6, v4, v5}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->x:Landroid/widget/Toast;

    if-eqz v4, :cond_1

    invoke-virtual {v4}, Landroid/widget/Toast;->cancel()V

    :cond_1
    invoke-static {p0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->x:Landroid/widget/Toast;

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    iput-boolean v3, v0, Lyj/b;->q:Z

    :cond_2
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    iget-object v1, v1, Ltj/a;->e:Ljava/util/ArrayList;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lyj/b;

    iget-boolean v6, v5, Lyj/b;->q:Z

    if-eqz v6, :cond_3

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v4}, Ltm/a;->v0(Landroid/content/Context;Ljava/util/ArrayList;)V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v4}, Lk9/c;->w0(Landroid/content/Context;Ljava/util/ArrayList;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    invoke-virtual {v1}, Ltj/a;->a()I

    move-result v1

    const/4 v4, 0x2

    if-ne v1, v4, :cond_5

    iget-boolean v1, v0, Lyj/b;->q:Z

    if-nez v1, :cond_6

    :cond_5
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    invoke-virtual {v1}, Ltj/a;->a()I

    move-result v1

    if-ne v1, v2, :cond_7

    iget-boolean v1, v0, Lyj/b;->q:Z

    if-nez v1, :cond_7

    :cond_6
    move v1, v2

    goto :goto_1

    :cond_7
    move v1, v3

    :goto_1
    if-eqz v1, :cond_a

    move v1, v3

    :goto_2
    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    invoke-virtual {v4}, Ltj/a;->getItemCount()I

    move-result v4

    if-ge v1, v4, :cond_a

    if-ne v1, p1, :cond_8

    goto :goto_3

    :cond_8
    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    iget-object v4, v4, Ltj/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lyj/b;

    iget-boolean v4, v4, Lyj/b;->q:Z

    if-eqz v4, :cond_9

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    invoke-virtual {v4, v1}, Landroidx/recyclerview/widget/k1;->notifyItemChanged(I)V

    :cond_9
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_a
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    invoke-virtual {v1, p1}, Landroidx/recyclerview/widget/k1;->notifyItemChanged(I)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->n:Landroid/view/MenuItem;

    if-eqz p1, :cond_c

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    invoke-virtual {v1}, Ltj/a;->a()I

    move-result v1

    if-le v1, v2, :cond_b

    move v1, v2

    goto :goto_4

    :cond_b
    move v1, v3

    :goto_4
    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    :cond_c
    invoke-virtual {v0}, Lyj/b;->a()Ljava/lang/String;

    move-result-object p1

    const-string v1, "com.samsung.android.app.taskedge.edgepanel.TaskEdgePanelProvider"

    invoke-static {p1, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_e

    iget-boolean p1, v0, Lyj/b;->q:Z

    if-eqz p1, :cond_e

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->z:[Ljava/lang/String;

    aget-object v0, p1, v3

    invoke-static {p0, v0}, Ln0/g;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    aget-object p1, p1, v2

    invoke-static {p0, p1}, Ln0/g;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    add-int/2addr p1, v0

    if-nez p1, :cond_d

    goto :goto_5

    :cond_d
    move v2, v3

    :goto_5
    if-nez v2, :cond_e

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object p1, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->i:Landroid/net/Uri;

    const-string v0, "showMediaPermissionDialog"

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1, v1}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    :cond_e
    return-void
.end method

.method public final k(Z)V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->n:Landroid/view/MenuItem;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->o:Landroid/view/MenuItem;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    :cond_1
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->m:Landroid/view/MenuItem;

    if-eqz v0, :cond_3

    invoke-interface {v0, p1}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->m:Landroid/view/MenuItem;

    invoke-interface {v0}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_3

    if-eqz p1, :cond_2

    const/16 v1, 0xff

    goto :goto_0

    :cond_2
    const/16 v1, 0x66

    :goto_0
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :cond_3
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->p:Landroid/view/MenuItem;

    if-eqz p0, :cond_4

    invoke-interface {p0, p1}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    :cond_4
    return-void
.end method

.method public final l()V
    .locals 6

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->m:Landroid/view/MenuItem;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    sget-boolean v2, Lxj/a;->j:Z

    if-nez v2, :cond_0

    sget-boolean v2, Lxj/a;->a:Z

    if-nez v2, :cond_1

    :cond_0
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    :cond_1
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->n:Landroid/view/MenuItem;

    const/4 v2, 0x1

    if-eqz v0, :cond_3

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    invoke-virtual {v3}, Ltj/a;->a()I

    move-result v3

    if-le v3, v2, :cond_2

    move v3, v2

    goto :goto_0

    :cond_2
    move v3, v1

    :goto_0
    invoke-interface {v0, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    :cond_3
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->o:Landroid/view/MenuItem;

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v2}, Ltm/a;->I(Landroid/content/Context;I)Ljava/util/ArrayList;

    move-result-object p0

    invoke-static {}, Landroid/os/UserHandle;->semGetMyUserId()I

    move-result v3

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lyj/b;

    invoke-virtual {v4}, Lyj/b;->i()Z

    move-result v5

    if-nez v5, :cond_4

    invoke-virtual {v4}, Lyj/b;->g()I

    move-result v4

    if-ne v4, v3, :cond_4

    move v1, v2

    :cond_5
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    :cond_6
    return-void
.end method

.method public final m()V
    .locals 9

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    iget-object v0, v0, Ltj/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->h:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViewsInLayout()V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ltm/a;->k0(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ltm/a;->I(Landroid/content/Context;I)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Ltm/a;->I(Landroid/content/Context;I)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const-string v5, "Edge.EdgePanels"

    sget-boolean v6, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->A:Z

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lyj/b;

    if-eqz v6, :cond_0

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "updateList selected "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Lyj/b;->a()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iput-boolean v2, v4, Lyj/b;->q:Z

    iget-object v5, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    iget-object v5, v5, Ltj/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lyj/b;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lyj/b;

    invoke-virtual {v7, v3}, Lyj/b;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    move v4, v8

    goto :goto_2

    :cond_4
    move v4, v2

    :goto_2
    if-eqz v4, :cond_2

    if-eqz v6, :cond_5

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v7, "updateList available "

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lyj/b;->a()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    iput-boolean v8, v3, Lyj/b;->q:Z

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    iget-object v4, v4, Ltj/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_6
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    return-void
.end method

.method public final onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/d0;->onActivityResult(IILandroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->m()V

    return-void
.end method

.method public final onBackPressed()V
    .locals 4

    invoke-super {p0}, Landroidx/activity/i;->onBackPressed()V

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->q:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->j:Z

    if-eqz v0, :cond_1

    sget-boolean v0, Lxj/a;->t:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->l:Lf/l;

    const-wide/16 v2, 0x1f4

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->l:Lf/l;

    const-wide/16 v2, 0x64

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 7

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f0a03bb

    const-wide/16 v2, 0x12c

    const/4 v4, 0x0

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object v0, v0, Ltj/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lyj/b;

    if-eqz p1, :cond_5

    iget-object v0, p1, Lyj/b;->o:Landroid/content/ComponentName;

    if-eqz v0, :cond_5

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->l:Lf/l;

    const/4 v5, -0x3

    invoke-virtual {v1, v5}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->l:Lf/l;

    iget p1, p1, Lyj/b;->i:I

    invoke-virtual {p0, v5, p1, v4, v0}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto/16 :goto_2

    :cond_0
    const v1, 0x7f0a011d

    if-eq v0, v1, :cond_1

    const v1, 0x7f0a01db

    if-eq v0, v1, :cond_1

    const v1, 0x7f0a03c7

    if-ne v0, v1, :cond_5

    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->l:Lf/l;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    iget-object v5, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    iget-object v5, v5, Ltj/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lyj/b;

    iput-object v5, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v6, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->l:Lf/l;

    invoke-virtual {v6, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v6

    if-eqz v6, :cond_2

    iget-object v6, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->l:Lf/l;

    invoke-virtual {v6, v0}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->l:Lf/l;

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->l:Lf/l;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :goto_0
    iget-boolean v0, v5, Lyj/b;->q:Z

    const/4 v1, 0x1

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    invoke-virtual {v0}, Ltj/a;->a()I

    move-result v0

    const/16 v2, 0xa

    if-lt v0, v2, :cond_3

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v4

    const v1, 0x7f110006

    invoke-virtual {p0, v1, v2, v0}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    goto :goto_2

    :cond_3
    iget-boolean v0, v5, Lyj/b;->q:Z

    xor-int/2addr v0, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v0, :cond_4

    const v0, 0x7f13007f

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_4
    const v0, 0x7f1301b9

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    const-string v0, ", "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v5, Lyj/b;->n:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v0, 0x7f13007e

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    :cond_5
    :goto_2
    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 4

    invoke-super {p0, p1}, Landroidx/appcompat/app/a;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-static {p0}, Lhi/a;->a0(Landroid/app/Activity;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->k:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {p0}, Lhi/a;->J(Landroid/content/Context;)Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    const/4 v2, 0x1

    const v3, 0x7f0902bf

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMaxWidth(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-static {p0, p1}, Lhi/a;->f(Landroid/content/Context;Landroid/view/Window;)V

    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 8

    invoke-super {p0, p1}, Landroidx/fragment/app/d0;->onCreate(Landroid/os/Bundle;)V

    sput-object p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->B:Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;

    new-instance v0, Lf/l;

    invoke-direct {v0, p0}, Lf/l;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->l:Lf/l;

    const/4 v0, 0x1

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->t:I

    if-eqz p1, :cond_0

    const-string v1, "activity_state"

    invoke-virtual {p1, v1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->t:I

    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    const-string v2, "FromPanel"

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->q:Z

    :cond_1
    const p1, 0x7f0d01c3

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->setContentView(I)V

    const p1, 0x7f0a060e

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getSupportActionBar()Lf/b;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1, v0}, Lf/b;->n(Z)V

    :cond_2
    const p1, 0x7f0a0084

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/appbar/AppBarLayout;

    invoke-virtual {p1, v1, v1, v0}, Lcom/google/android/material/appbar/AppBarLayout;->i(ZZZ)V

    const p1, 0x7f0a0147

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/appbar/CollapsingToolbarLayout;

    const v2, 0x7f1303a0

    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setTitle(Ljava/lang/CharSequence;)V

    const v2, 0x7f0602e9

    invoke-virtual {p0, v2}, Landroid/content/Context;->getColor(I)I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setExpandedTitleColor(I)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const v2, 0x7f0a0128

    invoke-virtual {p0, v2}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/RoundedCornerRelativeLayout;->a(Landroid/content/Context;Landroid/view/View;)V

    new-instance p1, Ltj/a;

    invoke-direct {p1, p0}, Ltj/a;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/k1;->setHasStableIds(Z)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    iput-object p0, p1, Ltj/a;->k:Landroid/view/View$OnClickListener;

    iput-object p0, p1, Ltj/a;->l:Landroid/view/View$OnKeyListener;

    iput-object p0, p1, Ltj/a;->m:Landroid/view/View$OnLongClickListener;

    const p1, 0x7f0a02d8

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->h:Landroidx/recyclerview/widget/RecyclerView;

    new-instance p1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {p1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>()V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->i:Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->l1(I)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->i:Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-static {p0}, Lhk/y;->m(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {p1, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;->m1(Z)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->h:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->i:Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/x1;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->h:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    invoke-virtual {p1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/k1;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->h:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setFocusable(Z)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->h:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setHasFixedSize(Z)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->h:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v2, Lqj/c;

    invoke-direct {v2}, Lqj/c;-><init>()V

    invoke-virtual {p1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/t1;)V

    const p1, 0x7f0a0225

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->k:Landroid/widget/Button;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f1300fb

    invoke-virtual {p0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "com.sec.android.app.samsungapps"

    invoke-static {v2, v4, v3}, Ltm/a;->y(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->k:Landroid/widget/Button;

    new-instance v2, Le2/a;

    const/16 v3, 0x1d

    invoke-direct {v2, v3, p0}, Le2/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-boolean p1, Lxj/a;->j:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->k:Landroid/widget/Button;

    const/16 v2, 0x8

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_3
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->m()V

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v2, 0x0

    const-string v3, "EdgePanels"

    if-eqz p1, :cond_4

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/content/ComponentName;

    goto :goto_0

    :cond_4
    move-object p1, v2

    :goto_0
    const/4 v4, 0x2

    if-eqz p1, :cond_7

    iget-object v5, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    iget-object v5, v5, Ltj/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v6, v1

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lyj/b;

    iget-object v7, v7, Lyj/b;->k:Landroid/content/ComponentName;

    invoke-virtual {v7, p1}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    goto :goto_2

    :cond_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_6
    const/4 v6, -0x1

    :goto_2
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, " targetedEdgePanel : "

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " position : "

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v5, "Edge.EdgePanels"

    invoke-static {v5, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-ltz v6, :cond_b

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->h:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v6}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollToPosition(I)V

    goto :goto_4

    :cond_7
    const-string p1, "pref"

    invoke-virtual {p0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v5, "panel_setting_first_start"

    invoke-interface {p1, v5, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-static {p0}, Lhk/y;->m(Landroid/content/Context;)Z

    move-result v6

    if-nez v6, :cond_a

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v5, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    invoke-virtual {p1}, Ltj/a;->getItemCount()I

    move-result p1

    const/4 v5, 0x5

    if-ge p1, v5, :cond_8

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->i:Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p1, v1, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->k1(II)V

    goto :goto_3

    :cond_8
    if-ne p1, v5, :cond_9

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->i:Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p1, v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->k1(II)V

    goto :goto_3

    :cond_9
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->i:Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p1, v4, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->k1(II)V

    :goto_3
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->h:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v5, Lcom/honeyspace/ui/common/widget/a;

    const/16 v6, 0x19

    invoke-direct {v5, v6, p0}, Lcom/honeyspace/ui/common/widget/a;-><init>(ILjava/lang/Object;)V

    const-wide/16 v6, 0x3e8

    invoke-virtual {p1, v5, v6, v7}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_4

    :cond_a
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->h:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    :cond_b
    :goto_4
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    invoke-virtual {p1}, Ltj/a;->getItemCount()I

    move-result p1

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->s:I

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lzn/a;->I(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->j:Z

    iget-object v5, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    iput-boolean p1, v5, Ltj/a;->j:Z

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_c

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Landroid/content/ComponentName;

    const-string v5, "extra_alert"

    invoke-virtual {p1, v5, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    goto :goto_5

    :cond_c
    move p1, v1

    move-object v3, v2

    :goto_5
    if-ne p1, v0, :cond_11

    iget v5, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->t:I

    if-ne v5, v0, :cond_11

    iget-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->j:Z

    if-eqz p1, :cond_d

    goto/16 :goto_7

    :cond_d
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    if-eqz v3, :cond_f

    iget-object p1, p1, Ltj/a;->e:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_10

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lyj/b;

    iget-object v6, v5, Lyj/b;->k:Landroid/content/ComponentName;

    invoke-virtual {v6, v3}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_e

    goto :goto_6

    :cond_f
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_10
    move-object v5, v2

    :goto_6
    if-eqz v5, :cond_13

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v3, 0x7f13037a

    invoke-virtual {p1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    new-array v6, v0, [Ljava/lang/Object;

    iget-object v5, v5, Lyj/b;->n:Ljava/lang/String;

    aput-object v5, v6, v1

    const v5, 0x7f130379

    invoke-virtual {v3, v5, v6}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Landroid/app/AlertDialog$Builder;

    invoke-direct {v5, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v3, Lqj/a;

    invoke-direct {v3, p0, v1}, Lqj/a;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;I)V

    const v5, 0x7f130074

    invoke-virtual {p1, v5, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    new-instance v3, Lqj/a;

    invoke-direct {v3, p0, v0}, Lqj/a;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;I)V

    const v5, 0x7f1300e7

    invoke-virtual {p1, v5, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    new-instance v3, Lqj/b;

    invoke-direct {v3, p0, v1}, Lqj/b;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;I)V

    invoke-virtual {p1, v3}, Landroid/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->v:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    goto :goto_7

    :cond_11
    if-ne p1, v4, :cond_13

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    new-array v3, v0, [Ljava/lang/Object;

    const/16 v5, 0xa

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v3, v1

    const v6, 0x7f110006

    invoke-virtual {p1, v6, v5, v3}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->x:Landroid/widget/Toast;

    if-eqz v3, :cond_12

    invoke-virtual {v3}, Landroid/widget/Toast;->cancel()V

    :cond_12
    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->x:Landroid/widget/Toast;

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_13
    :goto_7
    new-instance p1, Ltk/c;

    invoke-direct {p1, p0}, Ltk/c;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->w:Ltk/c;

    invoke-virtual {p1}, Ltk/c;->f()Z

    move-result p1

    if-nez p1, :cond_16

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->w:Ltk/c;

    iget-object p1, p1, Ltk/c;->a:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sget-object v3, Lcom/samsung/app/honeyspace/edge/settings/CheckForUpdateProvider;->e:Landroid/net/Uri;

    const-string v5, "isShowUpdatePopup"

    invoke-virtual {p1, v3, v5, v2, v2}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_14

    const-string v3, "isShow"

    invoke-virtual {p1, v3}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    goto :goto_8

    :cond_14
    move p1, v1

    :goto_8
    if-eqz p1, :cond_15

    goto :goto_9

    :cond_15
    move p1, v1

    goto :goto_a

    :cond_16
    :goto_9
    move p1, v0

    :goto_a
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Ltm/a;->V(Landroid/content/Context;)Z

    move-result v3

    if-eqz p1, :cond_18

    if-eqz v3, :cond_18

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->w:Ltk/c;

    invoke-virtual {p1}, Ltk/c;->g()Z

    move-result p1

    if-eqz p1, :cond_18

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->u:Landroid/app/AlertDialog;

    if-eqz p1, :cond_17

    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_17

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->u:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    :cond_17
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    new-array v5, v0, [Ljava/lang/Object;

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f130372

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v1

    const v1, 0x7f1303b2

    invoke-virtual {v3, v1, v5}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const v1, 0x7f130395

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v1, Lqj/a;

    invoke-direct {v1, p0, v4}, Lqj/a;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;I)V

    const v3, 0x7f1303b0

    invoke-virtual {p1, v3, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    new-instance v1, Lqj/a;

    const/4 v3, 0x3

    invoke-direct {v1, p0, v3}, Lqj/a;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;I)V

    const v3, 0x7f1303b1

    invoke-virtual {p1, v3, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    new-instance v1, Lqj/b;

    invoke-direct {v1, p0, v0}, Lqj/b;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;I)V

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->u:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :cond_18
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sget-object v0, Lcom/samsung/app/honeyspace/edge/common/logging/SALoggingConstants;->SA_LOGGING_CONTENT_URI:Landroid/net/Uri;

    const-string v1, "updateStatusLoggingItem"

    invoke-virtual {p1, v0, v1, v2, v2}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    invoke-static {p0}, Lhi/a;->a0(Landroid/app/Activity;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-static {p0, p1}, Lhi/a;->f(Landroid/content/Context;Landroid/view/Window;)V

    return-void
.end method

.method public final onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 1

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object p0

    const v0, 0x7f0f0008

    invoke-virtual {p0, v0, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const/4 p0, 0x1

    return p0
.end method

.method public final onDestroy()V
    .locals 4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->h:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViewsInLayout()V

    :cond_0
    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->q:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->j:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->l:Lf/l;

    if-eqz v0, :cond_1

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->l:Lf/l;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v2, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->i:Landroid/net/Uri;

    const-string v3, "openCocktailPanel"

    invoke-virtual {v0, v2, v3, v1, v1}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    :cond_1
    const/4 v0, 0x4

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->t:I

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->u:Landroid/app/AlertDialog;

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->v:Landroid/app/AlertDialog;

    sput-object v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->B:Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    iget-object v0, v0, Ltj/a;->i:Lr6/c;

    iget-object v0, v0, Lr6/c;->h:Ljava/lang/Object;

    check-cast v0, Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    invoke-super {p0}, Landroidx/appcompat/app/a;->onDestroy()V

    return-void
.end method

.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 2

    const/16 v0, 0x42

    const/4 v1, 0x0

    if-ne p2, v0, :cond_0

    const/4 p2, 0x1

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p3

    if-ne p2, p3, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->j(I)V

    invoke-virtual {p1, v1}, Landroid/view/View;->playSoundEffect(I)V

    :cond_0
    return v1
.end method

.method public final onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/16 v0, 0x22

    if-ne p1, v0, :cond_0

    invoke-virtual {p2}, Landroid/view/KeyEvent;->isCtrlPressed()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->i()V

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/a;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public final onLongClick(Landroid/view/View;)Z
    .locals 1

    const-string p1, "Edge.EdgePanels"

    const-string v0, "onLongClick"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/ReorderPanels;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v0, 0xa

    invoke-static {p0, p1, v0}, Lhi/a;->t0(Landroid/app/Activity;Landroid/content/Intent;I)V

    const/4 p0, 0x0

    return p0
.end method

.method public final onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 3

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const v0, 0x102002c

    const/4 v1, 0x1

    if-ne p1, v0, :cond_2

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "EG_111"

    const-string v2, "EG_1001"

    invoke-static {p1, v0, v2}, Lgi/k;->O(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->q:Z

    if-nez p1, :cond_1

    invoke-static {p0}, Lxn/s;->G(Landroid/app/Activity;)Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-static {p0, p1}, Ln0/o;->b(Landroid/app/Activity;Landroid/content/Intent;)Z

    goto/16 :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Activity "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " does not have a parent activity name specified. (Did you forget to add the android.support.PARENT_ACTIVITY <meta-data>  element in your manifest?)"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgeScreenSettingsMain;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v0, 0x4000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v0, "FromPanel"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "from_class"

    invoke-virtual {p1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {p0, p1}, Lhi/a;->s0(Landroid/content/Context;Landroid/content/Intent;)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    goto :goto_0

    :cond_2
    const v0, 0x7f0a0476

    if-ne p1, v0, :cond_3

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->i()V

    goto :goto_0

    :cond_3
    const v0, 0x7f0a042b

    if-ne p1, v0, :cond_4

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/ReorderPanels;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v0, 0xa

    invoke-static {p0, p1, v0}, Lhi/a;->t0(Landroid/app/Activity;Landroid/content/Intent;I)V

    goto :goto_0

    :cond_4
    const v0, 0x7f0a062c

    if-ne p1, v0, :cond_5

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v0, 0xb

    invoke-static {p0, p1, v0}, Lhi/a;->t0(Landroid/app/Activity;Landroid/content/Intent;I)V

    goto :goto_0

    :cond_5
    const v0, 0x7f0a0270

    if-ne p1, v0, :cond_6

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HideContentOnLockScreen;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {p0, p1}, Lhi/a;->s0(Landroid/content/Context;Landroid/content/Intent;)V

    :cond_6
    :goto_0
    return v1
.end method

.method public final onPause()V
    .locals 2

    const-string v0, "Edge.EdgePanels"

    const-string v1, "onPause"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->r:Lmd/h;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "launcherapps"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/LauncherApps;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->r:Lmd/h;

    invoke-virtual {v0, v1}, Landroid/content/pm/LauncherApps;->unregisterCallback(Landroid/content/pm/LauncherApps$Callback;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->r:Lmd/h;

    :goto_0
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ltm/a;->I(Landroid/content/Context;I)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->y:Ljava/util/ArrayList;

    invoke-super {p0}, Landroidx/fragment/app/d0;->onPause()V

    const/4 v0, 0x3

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->t:I

    return-void
.end method

.method public final onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    const v0, 0x7f0a0476

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->m:Landroid/view/MenuItem;

    const v0, 0x7f0a042b

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->n:Landroid/view/MenuItem;

    const v0, 0x7f0a062c

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->o:Landroid/view/MenuItem;

    const v0, 0x7f0a0270

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->p:Landroid/view/MenuItem;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->m:Landroid/view/MenuItem;

    const v1, 0x7f130238

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setTooltipText(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->l()V

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->j:Z

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->k(Z)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    move-result p0

    return p0
.end method

.method public final onResume()V
    .locals 8

    invoke-super {p0}, Landroidx/fragment/app/d0;->onResume()V

    invoke-static {p0}, Lhk/y;->i(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    const v0, 0x7f1300de

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v1

    const v0, 0x7f130073

    invoke-virtual {p0, v0, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lzn/a;->I(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->j:Z

    invoke-static {p0}, Lhi/a;->q0(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_9

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->j:Z

    if-nez v0, :cond_1

    goto/16 :goto_5

    :cond_1
    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    iput-boolean v0, v3, Ltj/a;->j:Z

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->t:I

    const/4 v3, 0x2

    if-eq v0, v2, :cond_6

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ltm/a;->k0(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v3}, Ltm/a;->I(Landroid/content/Context;I)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->h()Z

    move-result v4

    if-nez v4, :cond_5

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->y:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-eq v4, v5, :cond_2

    goto :goto_1

    :cond_2
    move v4, v1

    :goto_0
    iget-object v5, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->y:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_4

    iget-object v5, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->y:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lyj/b;

    invoke-virtual {v5}, Lyj/b;->a()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lyj/b;

    invoke-virtual {v6}, Lyj/b;->a()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3

    :goto_1
    move v1, v2

    goto :goto_2

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    :goto_2
    if-eqz v1, :cond_6

    :cond_5
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->m()V

    :cond_6
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->l()V

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->j:Z

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->k(Z)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->k:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {p0}, Lhi/a;->J(Landroid/content/Context;)Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    const v5, 0x7f0902bf

    invoke-virtual {v1, v5, v4, v2}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxWidth(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->r:Lmd/h;

    if-eqz v0, :cond_7

    goto :goto_3

    :cond_7
    new-instance v0, Lmd/h;

    invoke-direct {v0, v2, p0}, Lmd/h;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->r:Lmd/h;

    const-string v0, "launcherapps"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/LauncherApps;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->r:Lmd/h;

    invoke-virtual {v0, v1}, Landroid/content/pm/LauncherApps;->registerCallback(Landroid/content/pm/LauncherApps$Callback;)V

    :goto_3
    iput v3, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->t:I

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->q:Z

    const-string v1, "EG_0005"

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const-string v3, "eventID"

    invoke-virtual {v2, v3, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "detail"

    const-string v4, "1"

    invoke-virtual {v2, v3, v4}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v5, Lcom/samsung/app/honeyspace/edge/common/logging/SALoggingConstants;->SA_LOGGING_CONTENT_URI:Landroid/net/Uri;

    const-string v6, "sendEventLogWithoutSI"

    const/4 v7, 0x0

    invoke-virtual {v3, v5, v6, v7, v2}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    invoke-static {v0, v7, v1, v4, v7}, Lcom/samsung/app/honeyspace/edge/common/logging/SALoggingUtils;->printSALog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;)V

    goto :goto_4

    :cond_8
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "EG_101"

    const-string v3, "2"

    invoke-static {v0, v2, v1, v3}, Lgi/k;->Q(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_4
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "EG_111"

    invoke-static {p0, v0}, Lgi/k;->R(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_9
    :goto_5
    const v0, 0x7f13015d

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public final onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "activity_state"

    const/4 v1, 0x5

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-super {p0, p1}, Landroidx/activity/i;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

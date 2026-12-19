.class public final synthetic Landroidx/picker/widget/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroidx/picker/widget/u;


# direct methods
.method public synthetic constructor <init>(Landroidx/picker/widget/u;I)V
    .locals 0

    iput p2, p0, Landroidx/picker/widget/p;->e:I

    iput-object p1, p0, Landroidx/picker/widget/p;->h:Landroidx/picker/widget/u;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget v0, p0, Landroidx/picker/widget/p;->e:I

    iget-object p0, p0, Landroidx/picker/widget/p;->h:Landroidx/picker/widget/u;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p0, p0, Landroidx/picker/widget/u;->e:Lt1/h;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    return-void

    :goto_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Landroidx/picker/widget/u;->j:Ly1/a;

    iget-object v1, v1, Ly1/a;->b:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lp2/h;

    instance-of v3, v2, Lp2/c;

    if-eqz v3, :cond_0

    check-cast v2, Lp2/c;

    iget-object v2, v2, Lp2/c;->c:Landroidx/picker/loader/select/SelectableItem;

    if-eqz v2, :cond_0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    iget-object p0, p0, Landroidx/picker/widget/u;->k:Lm2/e;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Lm2/e;->b:Landroidx/picker/loader/select/AllAppsSelectableItem;

    if-eqz p0, :cond_2

    invoke-virtual {p0, v0}, Landroidx/picker/loader/select/AllAppsSelectableItem;->reset(Ljava/util/List;)V

    :cond_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.class public final Landroidx/picker/widget/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/picker/widget/b;


# instance fields
.field public final synthetic e:Landroidx/picker/widget/SeslAppPickerSelectLayout;


# direct methods
.method public constructor <init>(Landroidx/picker/widget/SeslAppPickerSelectLayout;)V
    .locals 0

    iput-object p1, p0, Landroidx/picker/widget/j;->e:Landroidx/picker/widget/SeslAppPickerSelectLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ln2/c;Z)V
    .locals 6

    const/4 v0, 0x1

    iget-object v1, p0, Landroidx/picker/widget/j;->e:Landroidx/picker/widget/SeslAppPickerSelectLayout;

    if-eqz p2, :cond_5

    iget-object v2, v1, Landroidx/picker/widget/SeslAppPickerSelectLayout;->l:Landroidx/picker/widget/m;

    iget-object v3, v2, Landroidx/picker/widget/m;->h:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, p1}, Ljava/util/AbstractMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    iget-object v2, v2, Landroidx/picker/widget/m;->e:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, p1}, Ljava/util/AbstractMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    :goto_0
    move v2, v0

    goto :goto_1

    :cond_1
    move v2, v4

    :goto_1
    if-eqz v2, :cond_2

    goto/16 :goto_3

    :cond_2
    iget-object v2, v1, Landroidx/picker/widget/SeslAppPickerSelectLayout;->e:Landroidx/picker/widget/u;

    invoke-virtual {v2, p1}, Landroidx/picker/widget/u;->e(Ln2/c;)Ln2/b;

    move-result-object v2

    iget-object v3, v1, Landroidx/picker/widget/SeslAppPickerSelectLayout;->e:Landroidx/picker/widget/u;

    invoke-virtual {v3}, Landroidx/picker/widget/u;->getAppDataList()Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->h(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v3

    instance-of v5, v2, Ln2/d;

    if-eqz v5, :cond_4

    invoke-static {v3, p1}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->g(Ljava/util/ArrayList;Ln2/c;)Lo2/a;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Lo2/a;->g()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {v1, v3}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->c(Lo2/a;)V

    goto/16 :goto_3

    :cond_3
    check-cast v2, Ln2/d;

    invoke-static {v2}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->e(Ln2/d;)Ln2/d;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->a(Ln2/d;)V

    new-array v3, v0, [Ln2/b;

    aput-object v2, v3, v4

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->b(Ljava/util/List;)V

    goto :goto_3

    :cond_4
    instance-of v3, v2, Lo2/a;

    if-eqz v3, :cond_b

    check-cast v2, Lo2/a;

    invoke-virtual {v1, v2}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->c(Lo2/a;)V

    goto :goto_3

    :cond_5
    iget-object v2, v1, Landroidx/picker/widget/SeslAppPickerSelectLayout;->l:Landroidx/picker/widget/m;

    invoke-virtual {v2, p1}, Landroidx/picker/widget/m;->a(Ln2/c;)Ln2/d;

    move-result-object v3

    iget-object v4, v1, Landroidx/picker/widget/SeslAppPickerSelectLayout;->e:Landroidx/picker/widget/u;

    invoke-virtual {v4}, Landroidx/picker/widget/u;->getAppDataList()Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->h(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v4

    if-nez v3, :cond_a

    invoke-static {v4, p1}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->g(Ljava/util/ArrayList;Ln2/c;)Lo2/a;

    move-result-object v3

    if-nez v3, :cond_6

    goto :goto_3

    :cond_6
    iget-object v4, v3, Lo2/a;->a:Ln2/c;

    invoke-virtual {v2, v4}, Landroidx/picker/widget/m;->a(Ln2/c;)Ln2/d;

    move-result-object v2

    if-nez v2, :cond_7

    goto :goto_3

    :cond_7
    invoke-virtual {v1, v2}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->j(Ln2/d;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, v3, Lo2/a;->d:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_8
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ln2/d;

    invoke-interface {v4}, Ln2/d;->g()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-static {v4}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->e(Ln2/d;)Ln2/d;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->a(Ln2/d;)V

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_9
    invoke-virtual {v1, v2}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->b(Ljava/util/List;)V

    goto :goto_3

    :cond_a
    invoke-virtual {v1, v3}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->j(Ln2/d;)V

    :cond_b
    :goto_3
    new-instance v2, Landroidx/picker/widget/i;

    invoke-direct {v2, p0, v0}, Landroidx/picker/widget/i;-><init>(Landroidx/picker/widget/j;I)V

    invoke-virtual {v1, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    iget-object p0, v1, Landroidx/picker/widget/SeslAppPickerSelectLayout;->k:Landroidx/picker/widget/b;

    if-eqz p0, :cond_c

    invoke-interface {p0, p1, p2}, Landroidx/picker/widget/b;->a(Ln2/c;Z)V

    :cond_c
    return-void
.end method

.method public final b(Z)V
    .locals 3

    iget-object v0, p0, Landroidx/picker/widget/j;->e:Landroidx/picker/widget/SeslAppPickerSelectLayout;

    invoke-virtual {v0}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->d()V

    if-eqz p1, :cond_0

    iget-object v1, v0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->e:Landroidx/picker/widget/u;

    invoke-virtual {v1}, Landroidx/picker/widget/u;->getAppDataList()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->n(Ljava/util/List;)V

    :cond_0
    iget-boolean v1, v0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->j:Z

    if-eqz v1, :cond_1

    iget-object v1, v0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->l:Landroidx/picker/widget/m;

    invoke-virtual {v1}, Landroidx/picker/widget/m;->b()Ljava/util/ArrayList;

    move-result-object v1

    iget-object v2, v0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->i:Landroidx/picker/widget/SeslAppPickerGridView;

    invoke-virtual {v2, v1}, Landroidx/picker/widget/u;->k(Ljava/util/List;)V

    new-instance v1, Landroidx/picker/widget/i;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroidx/picker/widget/i;-><init>(Landroidx/picker/widget/j;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_1
    iget-object p0, v0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->k:Landroidx/picker/widget/b;

    if-eqz p0, :cond_2

    invoke-interface {p0, p1}, Landroidx/picker/widget/b;->b(Z)V

    :cond_2
    return-void
.end method

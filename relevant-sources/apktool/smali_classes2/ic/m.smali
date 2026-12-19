.class public final synthetic Lic/m;
.super Lkotlin/jvm/internal/j;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:I


# direct methods
.method public constructor <init>(ILjava/lang/Object;)V
    .locals 13

    iput p1, p0, Lic/m;->e:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 v2, 0x2

    const-class v4, Lic/o;

    const-string v5, "onDropPendingIcon"

    const-string v6, "onDropPendingIcon(Lcom/honeyspace/ui/common/iconview/IconView;Ljava/util/List;)V"

    move-object v1, p0

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v8, 0x2

    const-class v10, Lic/t;

    const-string v11, "onDrop"

    const-string v12, "onDrop(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V"

    move-object v7, p0

    move-object v9, p2

    invoke-direct/range {v7 .. v12}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lic/m;->e:I

    const-string v2, "p1"

    const-string v3, "p0"

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    check-cast p1, Lcom/honeyspace/ui/common/iconview/IconView;

    check-cast p2, Ljava/util/List;

    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lic/o;

    iget-object v1, p0, Lic/o;->t:Landroid/view/DragEvent;

    if-eqz v1, :cond_2

    iget-object v2, p0, Lic/o;->s:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v2, :cond_2

    sget-object v3, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->getMaxCountInPreview()I

    move-result v3

    instance-of v4, p1, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-eqz v4, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconSupplier()Lx0/h;

    move-result-object v4

    const-string v5, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.FolderIconSupplier"

    invoke-static {v4, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->getDrawIconCount()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v4

    invoke-virtual {p0, v4, v1, v3}, Lic/o;->m(Ljava/util/List;Landroid/view/DragEvent;I)Ljava/util/ArrayList;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v4

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {p0, v4, v1, v3}, Lic/o;->m(Ljava/util/List;Landroid/view/DragEvent;I)Ljava/util/ArrayList;

    move-result-object v1

    :goto_0
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {p2, v4}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getFromType()Lcom/honeyspace/ui/common/drag/DragType;

    move-result-object p2

    invoke-static {p2}, Lic/o;->p(Lcom/honeyspace/ui/common/drag/DragType;)Z

    move-result p2

    invoke-virtual {p0, p1, v3, v1, p2}, Lic/o;->g(Lcom/honeyspace/ui/common/iconview/IconView;Ljava/util/ArrayList;Ljava/util/List;Z)V

    :cond_2
    const/4 p1, 0x0

    iput-object p1, p0, Lic/o;->t:Landroid/view/DragEvent;

    iput-object p1, p0, Lic/o;->s:Lcom/honeyspace/ui/common/drag/DragInfo;

    return-object v0

    :goto_2
    check-cast p1, Lcom/honeyspace/ui/common/drag/DropTarget;

    check-cast p2, Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lic/t;

    invoke-virtual {p0, p1, p2}, Lic/o;->t(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

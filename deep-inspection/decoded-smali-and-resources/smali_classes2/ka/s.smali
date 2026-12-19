.class public final synthetic Lka/s;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/ui/common/iconview/FolderIconView;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/common/iconview/FolderIconView;I)V
    .locals 0

    iput p2, p0, Lka/s;->e:I

    iput-object p1, p0, Lka/s;->h:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget v0, p0, Lka/s;->e:I

    const-string v1, "$it"

    iget-object p0, p0, Lka/s;->h:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    sget v0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->I:I

    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    return-void

    :pswitch_1
    const-string v0, "$openFolderView"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    return-void

    :pswitch_2
    sget v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->t:I

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    return-void

    :pswitch_3
    sget v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->t:I

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    return-void

    :goto_0
    sget v0, Landroidx/recyclerview/widget/n;->n:I

    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

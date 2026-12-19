.class public final Lyi/j;
.super Leb/x2;
.source "SourceFile"


# instance fields
.field public final r:Landroid/view/ViewGroup;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;Lcom/honeyspace/ui/common/iconview/FolderIconView;Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "viewModel"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p5}, Leb/x2;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;Lhb/i0;Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;)V

    iput-object p2, p0, Lyi/j;->r:Landroid/view/ViewGroup;

    return-void
.end method


# virtual methods
.method public final a(Lcom/honeyspace/sdk/HoneyState;)V
    .locals 0

    const-string p0, "honeyState"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final c(Lcom/honeyspace/sdk/HoneyState;JZ)V
    .locals 1

    const-string v0, "state"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1, p2, p3, p4}, Leb/n1;->c(Lcom/honeyspace/sdk/HoneyState;JZ)V

    iget-object p1, p0, Leb/n1;->n:Landroid/widget/ImageView;

    iget-object p0, p0, Lyi/j;->r:Landroid/view/ViewGroup;

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public final f(Lcom/honeyspace/sdk/HoneyState;)V
    .locals 1

    const-string v0, "honeyState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Leb/n1;->n:Landroid/widget/ImageView;

    if-eqz p1, :cond_0

    invoke-static {p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, Leb/n1;->n:Landroid/widget/ImageView;

    return-void
.end method

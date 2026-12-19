.class final Lcom/honeyspace/ui/common/iconview/FolderIconView$setFolderBackground$1$endCallback$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/iconview/FolderIconView;->setFolderBackground(Landroid/graphics/drawable/Drawable;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/a;"
    }
.end annotation


# instance fields
.field final synthetic $supplier:Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

.field final synthetic this$0:Lcom/honeyspace/ui/common/iconview/FolderIconView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;Lcom/honeyspace/ui/common/iconview/FolderIconView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/FolderIconView$setFolderBackground$1$endCallback$1;->$supplier:Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    iput-object p2, p0, Lcom/honeyspace/ui/common/iconview/FolderIconView$setFolderBackground$1$endCallback$1;->this$0:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/FolderIconView$setFolderBackground$1$endCallback$1;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/FolderIconView$setFolderBackground$1$endCallback$1;->$supplier:Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->setDrawOnlyIcon(Z)V

    .line 3
    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/FolderIconView$setFolderBackground$1$endCallback$1;->$supplier:Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->setIcon(Landroid/graphics/drawable/Drawable;)V

    .line 4
    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/FolderIconView$setFolderBackground$1$endCallback$1;->this$0:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/FolderIconView$setFolderBackground$1$endCallback$1;->$supplier:Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->get()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/iconview/IconView;->setIcon(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

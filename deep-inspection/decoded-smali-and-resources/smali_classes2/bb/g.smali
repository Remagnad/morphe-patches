.class public abstract Lbb/g;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Lcom/honeyspace/ui/common/iconview/FolderIconView;

.field public h:Lcom/honeyspace/sdk/source/entity/FolderItem;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/common/iconview/FolderIconView;)V
    .locals 1

    const/16 v0, 0x8

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lbb/g;->e:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/honeyspace/sdk/source/entity/FolderItem;)V
.end method

.class public abstract Lrf/a;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# static fields
.field public static final synthetic i:I


# instance fields
.field public final e:Lcom/honeyspace/ui/common/iconview/IconView;

.field public h:Lcom/honeyspace/sdk/source/entity/IconItem;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/common/iconview/IconView;)V
    .locals 1

    const/16 v0, 0xa

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lrf/a;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    return-void
.end method


# virtual methods
.method public final c()Lcom/honeyspace/sdk/source/entity/IconItem;
    .locals 0

    iget-object p0, p0, Lrf/a;->h:Lcom/honeyspace/sdk/source/entity/IconItem;

    return-object p0
.end method

.method public abstract d(Lcom/honeyspace/sdk/source/entity/IconItem;)V
.end method

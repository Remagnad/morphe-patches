.class public Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;
.super Lp3/n;
.source "SourceFile"


# instance fields
.field public T:Landroid/view/View;

.field public final U:Landroid/util/ArraySet;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lp3/n;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p1, Landroid/util/ArraySet;

    invoke-direct {p1}, Landroid/util/ArraySet;-><init>()V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;->U:Landroid/util/ArraySet;

    return-void
.end method


# virtual methods
.method public setListViewId(I)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;->U:Landroid/util/ArraySet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    return-void
.end method

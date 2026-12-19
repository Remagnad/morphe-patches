.class public final synthetic Lof/m1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic e:Lof/n2;

.field public final synthetic h:Lcom/honeyspace/sdk/Honey;

.field public final synthetic i:Llf/g0;

.field public final synthetic j:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lof/n2;Lcom/honeyspace/sdk/Honey;Llf/g0;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lof/m1;->e:Lof/n2;

    iput-object p2, p0, Lof/m1;->h:Lcom/honeyspace/sdk/Honey;

    iput-object p3, p0, Lof/m1;->i:Llf/g0;

    iput-object p4, p0, Lof/m1;->j:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 3

    const-string p1, "this$0"

    iget-object v0, p0, Lof/m1;->e:Lof/n2;

    invoke-static {v0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "$this_apply"

    iget-object v1, p0, Lof/m1;->h:Lcom/honeyspace/sdk/Honey;

    invoke-static {v1, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "$this_addToPage"

    iget-object v2, p0, Lof/m1;->i:Llf/g0;

    invoke-static {v2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "$view"

    iget-object p0, p0, Lof/m1;->j:Landroid/view/View;

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2, p0}, Lof/n2;->u(Lcom/honeyspace/sdk/Honey;Llf/g0;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

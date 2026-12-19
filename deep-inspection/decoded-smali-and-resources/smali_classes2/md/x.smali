.class public final synthetic Lmd/x;
.super Lkotlin/jvm/internal/j;
.source "SourceFile"

# interfaces
.implements Lum/e;


# direct methods
.method public constructor <init>(Lmd/n;)V
    .locals 6

    const/4 v1, 0x2

    const-class v3, Lmd/n;

    const-string v4, "removeKey"

    const-string v5, "removeKey(Ljava/lang/String;Landroid/os/UserHandle;)V"

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Ljava/lang/String;

    check-cast p2, Landroid/os/UserHandle;

    const-string v0, "p0"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "p1"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lmd/n;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Lmd/n;->l:Ljava/util/List;

    new-instance v0, Lcom/honeyspace/core/repository/o0;

    const/4 v1, 0x4

    invoke-direct {v0, p1, p2, v1}, Lcom/honeyspace/core/repository/o0;-><init>(Ljava/lang/String;Landroid/os/UserHandle;I)V

    new-instance p1, Lcom/honeyspace/ui/common/widget/d;

    const/16 p2, 0x1a

    invoke-direct {p1, p2, v0}, Lcom/honeyspace/ui/common/widget/d;-><init>(ILum/c;)V

    invoke-interface {p0, p1}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

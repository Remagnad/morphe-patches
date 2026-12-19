.class public final Lvh/d;
.super Landroid/database/ContentObserver;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lvh/e;


# direct methods
.method public constructor <init>(Lvh/e;Landroid/os/Handler;)V
    .locals 0

    iput-object p1, p0, Lvh/d;->a:Lvh/e;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public final onChange(Z)V
    .locals 2

    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    iget-object p1, p0, Lvh/d;->a:Lvh/e;

    iget-object p1, p1, Lvh/e;->b:Ljava/util/concurrent/Executor;

    new-instance v0, Lcom/honeyspace/ui/common/widget/a;

    const/16 v1, 0x13

    invoke-direct {v0, v1, p0}, Lcom/honeyspace/ui/common/widget/a;-><init>(ILjava/lang/Object;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

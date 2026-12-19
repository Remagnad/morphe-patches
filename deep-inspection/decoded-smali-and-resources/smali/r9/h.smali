.class public final Lr9/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lo9/g;


# instance fields
.field public final synthetic e:Lr9/n;


# direct methods
.method public synthetic constructor <init>(Lr9/n;)V
    .locals 0

    iput-object p1, p0, Lr9/h;->e:Lr9/n;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Lcom/honeyspace/ui/common/entity/HoneyPot;
    .locals 0

    iget-object p0, p0, Lr9/h;->e:Lr9/n;

    return-object p0
.end method

.method public b(I)V
    .locals 2

    const-string v0, "onSwiped: "

    const-string v1, "SearchUI"

    invoke-static {v0, p1, v1}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    iget-object p0, p0, Lr9/h;->e:Lr9/n;

    invoke-virtual {p0}, Lr9/n;->k()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p0, p0, Lr9/n;->G:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

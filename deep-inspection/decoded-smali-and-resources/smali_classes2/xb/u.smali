.class public final Lxb/u;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:Lrb/a;

.field public final synthetic h:Lxb/m0;


# direct methods
.method public constructor <init>(Lrb/a;Lxb/m0;)V
    .locals 0

    iput-object p1, p0, Lxb/u;->e:Lrb/a;

    iput-object p2, p0, Lxb/u;->h:Lxb/m0;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, Lxb/u;->e:Lrb/a;

    iget-object v1, v0, Lrb/a;->h:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;

    new-instance v2, Lf/e;

    const/16 v3, 0x1c

    iget-object p0, p0, Lxb/u;->h:Lxb/m0;

    invoke-direct {v2, v3, p0, v0}, Lf/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

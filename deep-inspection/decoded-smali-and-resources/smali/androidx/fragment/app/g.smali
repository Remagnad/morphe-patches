.class public final Landroidx/fragment/app/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Landroidx/fragment/app/u1;

.field public final synthetic h:Landroidx/fragment/app/u1;

.field public final synthetic i:Z


# direct methods
.method public constructor <init>(Landroidx/fragment/app/u1;Landroidx/fragment/app/u1;ZLandroidx/collection/b;)V
    .locals 0

    iput-object p1, p0, Landroidx/fragment/app/g;->e:Landroidx/fragment/app/u1;

    iput-object p2, p0, Landroidx/fragment/app/g;->h:Landroidx/fragment/app/u1;

    iput-boolean p3, p0, Landroidx/fragment/app/g;->i:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Landroidx/fragment/app/g;->e:Landroidx/fragment/app/u1;

    iget-object v0, v0, Landroidx/fragment/app/u1;->c:Landroidx/fragment/app/Fragment;

    iget-object v1, p0, Landroidx/fragment/app/g;->h:Landroidx/fragment/app/u1;

    iget-object v1, v1, Landroidx/fragment/app/u1;->c:Landroidx/fragment/app/Fragment;

    sget-object v2, Landroidx/fragment/app/j1;->a:Landroidx/fragment/app/o1;

    iget-boolean p0, p0, Landroidx/fragment/app/g;->i:Z

    if-eqz p0, :cond_0

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->getEnterTransitionCallback()Ln0/s;

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getEnterTransitionCallback()Ln0/s;

    :goto_0
    return-void
.end method

.class public final Lh8/b2;
.super Lh8/p2;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 2
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lh8/p2;-><init>(Ljava/lang/Object;I)V

    return-void
.end method

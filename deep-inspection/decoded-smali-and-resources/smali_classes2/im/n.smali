.class public final Lim/n;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lw6/f;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lw6/f;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lw6/f;-><init>(Lw1/a;)V

    iput-object v0, p0, Lim/n;->a:Lw6/f;

    return-void
.end method

.class public final Lr3/a;
.super Lr3/w;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lr3/w;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lr3/w;->E:Z

    new-instance v0, Lr3/i;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lr3/i;-><init>(I)V

    invoke-virtual {p0, v0}, Lr3/w;->I(Lr3/r;)V

    new-instance v0, Lr3/f;

    invoke-direct {v0}, Lr3/f;-><init>()V

    invoke-virtual {p0, v0}, Lr3/w;->I(Lr3/r;)V

    new-instance v0, Lr3/i;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lr3/i;-><init>(I)V

    invoke-virtual {p0, v0}, Lr3/w;->I(Lr3/r;)V

    return-void
.end method

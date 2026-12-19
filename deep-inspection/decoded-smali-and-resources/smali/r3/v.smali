.class public final Lr3/v;
.super Lr3/s;
.source "SourceFile"


# instance fields
.field public final e:Lr3/w;


# direct methods
.method public constructor <init>(Lr3/w;)V
    .locals 0

    invoke-direct {p0}, Lr3/s;-><init>()V

    iput-object p1, p0, Lr3/v;->e:Lr3/w;

    return-void
.end method


# virtual methods
.method public final c(Lr3/r;)V
    .locals 2

    iget-object v0, p0, Lr3/v;->e:Lr3/w;

    iget v1, v0, Lr3/w;->F:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Lr3/w;->F:I

    if-nez v1, :cond_0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lr3/w;->G:Z

    invoke-virtual {v0}, Lr3/r;->n()V

    :cond_0
    invoke-virtual {p1, p0}, Lr3/r;->w(Lr3/q;)V

    return-void
.end method

.method public final e(Lr3/r;)V
    .locals 0

    iget-object p0, p0, Lr3/v;->e:Lr3/w;

    iget-boolean p1, p0, Lr3/w;->G:Z

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lr3/r;->G()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lr3/w;->G:Z

    :cond_0
    return-void
.end method

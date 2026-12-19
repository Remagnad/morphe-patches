.class public final Lq7/s0;
.super Lq7/x;
.source "SourceFile"


# instance fields
.field public final synthetic e:Lq7/x0;

.field public final synthetic h:Lq7/y0;


# direct methods
.method public constructor <init>(Lq7/y0;Lq7/x0;)V
    .locals 0

    iput-object p1, p0, Lq7/s0;->h:Lq7/y0;

    iput-object p2, p0, Lq7/s0;->e:Lq7/x0;

    invoke-direct {p0}, Lq7/x;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 2

    iget-object v0, p0, Lq7/s0;->e:Lq7/x0;

    iget v1, v0, Lq7/x0;->b:I

    if-nez v1, :cond_0

    iget-object v0, v0, Lq7/x0;->a:Ljava/lang/Object;

    iget-object p0, p0, Lq7/s0;->h:Lq7/y0;

    invoke-virtual {p0, v0}, Lq7/y0;->j(Ljava/lang/Object;)I

    move-result p0

    return p0

    :cond_0
    return v1
.end method

.method public final b()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lq7/s0;->e:Lq7/x0;

    iget-object p0, p0, Lq7/x0;->a:Ljava/lang/Object;

    return-object p0
.end method

.class public final enum Lq7/u0;
.super Lq7/w0;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "SIZE"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lq7/w0;-><init>(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final a(Lq7/x0;)I
    .locals 0

    iget p0, p1, Lq7/x0;->b:I

    return p0
.end method

.method public final b(Lq7/x0;)J
    .locals 0

    if-nez p1, :cond_0

    const-wide/16 p0, 0x0

    goto :goto_0

    :cond_0
    iget-wide p0, p1, Lq7/x0;->d:J

    :goto_0
    return-wide p0
.end method

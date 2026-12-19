.class public final enum Lq7/v0;
.super Lq7/w0;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "DISTINCT"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lq7/w0;-><init>(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final a(Lq7/x0;)I
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final b(Lq7/x0;)J
    .locals 0

    if-nez p1, :cond_0

    const-wide/16 p0, 0x0

    goto :goto_0

    :cond_0
    iget p0, p1, Lq7/x0;->c:I

    int-to-long p0, p0

    :goto_0
    return-wide p0
.end method

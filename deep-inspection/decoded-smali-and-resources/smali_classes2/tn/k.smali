.class public final Ltn/k;
.super Lon/a;
.source "SourceFile"


# instance fields
.field public final synthetic h:I

.field public final synthetic i:J

.field public final synthetic j:Ltn/u;


# direct methods
.method public varargs constructor <init>(Ltn/u;[Ljava/lang/Object;IJ)V
    .locals 0

    iput-object p1, p0, Ltn/k;->j:Ltn/u;

    iput p3, p0, Ltn/k;->h:I

    iput-wide p4, p0, Ltn/k;->i:J

    const-string p1, "OkHttp Window Update %s stream %d"

    invoke-direct {p0, p1, p2}, Lon/a;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    iget-object v0, p0, Ltn/k;->j:Ltn/u;

    :try_start_0
    iget-object v1, v0, Ltn/u;->w:Ltn/a0;

    iget v2, p0, Ltn/k;->h:I

    iget-wide v3, p0, Ltn/k;->i:J

    invoke-virtual {v1, v2, v3, v4}, Ltn/a0;->d0(IJ)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    invoke-virtual {v0}, Ltn/u;->U()V

    :goto_0
    return-void
.end method

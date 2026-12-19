.class public final Lc9/s;
.super Lc9/d;
.source "SourceFile"


# instance fields
.field public m:Ljava/lang/String;

.field public n:J

.field public o:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Lc9/d;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lc9/s;->m:Ljava/lang/String;

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lc9/s;->n:J

    iput-object v0, p0, Lc9/s;->o:Ljava/lang/String;

    return-void
.end method

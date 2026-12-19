.class public final Lc9/h0;
.super Lc9/i0;
.source "SourceFile"


# instance fields
.field public m:Ljava/lang/String;

.field public n:Ljava/lang/String;

.field public o:J

.field public p:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Lc9/i0;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lc9/h0;->m:Ljava/lang/String;

    iput-object v0, p0, Lc9/h0;->n:Ljava/lang/String;

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lc9/h0;->o:J

    iput-object v0, p0, Lc9/h0;->p:Ljava/lang/String;

    return-void
.end method

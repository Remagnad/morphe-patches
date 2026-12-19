.class public final Lc9/q;
.super Lc9/d;
.source "SourceFile"


# instance fields
.field public final m:I

.field public n:Ljava/lang/String;

.field public o:J

.field public p:Ljava/lang/String;

.field public q:Landroid/net/Uri;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Lc9/d;-><init>()V

    const/4 v0, 0x4

    iput v0, p0, Lc9/q;->m:I

    const-string v0, ""

    iput-object v0, p0, Lc9/q;->n:Ljava/lang/String;

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lc9/q;->o:J

    iput-object v0, p0, Lc9/q;->p:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final c()I
    .locals 0

    iget p0, p0, Lc9/q;->m:I

    return p0
.end method

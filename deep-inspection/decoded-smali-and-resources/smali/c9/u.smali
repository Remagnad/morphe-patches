.class public final Lc9/u;
.super Lc9/i0;
.source "SourceFile"


# instance fields
.field public final m:I

.field public n:Ljava/lang/String;

.field public o:Ljava/lang/String;

.field public p:Landroid/net/Uri;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lc9/i0;-><init>()V

    const/16 v0, 0xa

    iput v0, p0, Lc9/u;->m:I

    const-string v0, ""

    iput-object v0, p0, Lc9/u;->n:Ljava/lang/String;

    iput-object v0, p0, Lc9/u;->o:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final c()I
    .locals 0

    iget p0, p0, Lc9/u;->m:I

    return p0
.end method

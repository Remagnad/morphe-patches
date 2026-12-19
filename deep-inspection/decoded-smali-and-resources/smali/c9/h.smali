.class public final Lc9/h;
.super Lc9/d;
.source "SourceFile"


# instance fields
.field public final m:I

.field public n:Ljava/lang/String;

.field public o:Ljava/lang/String;

.field public p:Ljava/lang/String;

.field public final q:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lc9/d;-><init>()V

    const/4 v0, 0x4

    iput v0, p0, Lc9/h;->m:I

    const-string v0, ""

    iput-object v0, p0, Lc9/h;->n:Ljava/lang/String;

    iput-object v0, p0, Lc9/h;->o:Ljava/lang/String;

    iput-object v0, p0, Lc9/h;->p:Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lc9/h;->q:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final c()I
    .locals 0

    iget p0, p0, Lc9/h;->m:I

    return p0
.end method

.class public final Lc9/n;
.super Lc9/i0;
.source "SourceFile"


# instance fields
.field public final m:I

.field public n:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lc9/i0;-><init>()V

    const/16 v0, 0xd

    iput v0, p0, Lc9/n;->m:I

    const-string v0, ""

    iput-object v0, p0, Lc9/n;->n:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final c()I
    .locals 0

    iget p0, p0, Lc9/n;->m:I

    return p0
.end method

.class public final Leb/c2;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Leb/b2;


# direct methods
.method public constructor <init>(Leb/m2;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Leb/b2;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p1}, Leb/b2;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Leb/c2;->a:Leb/b2;

    return-void
.end method

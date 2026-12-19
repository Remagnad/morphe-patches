.class public final Lhj/w;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ln8/b;


# direct methods
.method public constructor <init>(Lhj/z;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ln8/b;

    const/16 v1, 0xb

    invoke-direct {v0, v1, p1}, Ln8/b;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lhj/w;->a:Ln8/b;

    return-void
.end method

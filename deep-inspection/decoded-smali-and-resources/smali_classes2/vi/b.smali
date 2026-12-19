.class public final Lvi/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lvi/a;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lvi/a;

    invoke-direct {v0}, Lvi/a;-><init>()V

    iput-object v0, p0, Lvi/b;->a:Lvi/a;

    return-void
.end method

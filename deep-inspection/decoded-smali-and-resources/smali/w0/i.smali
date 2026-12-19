.class public final Lw0/i;
.super Lw0/h;
.source "SourceFile"


# instance fields
.field public final i:Z


# direct methods
.method public constructor <init>(Loc/a;Z)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lw0/h;-><init>(ILjava/lang/Object;)V

    iput-boolean p2, p0, Lw0/i;->i:Z

    return-void
.end method


# virtual methods
.method public final c()Z
    .locals 0

    iget-boolean p0, p0, Lw0/i;->i:Z

    return p0
.end method

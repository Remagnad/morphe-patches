.class public abstract Lpi/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lpi/a;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lpi/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lpi/a;-><init>(I)V

    sput-object v0, Lpi/b;->a:Lpi/a;

    return-void
.end method

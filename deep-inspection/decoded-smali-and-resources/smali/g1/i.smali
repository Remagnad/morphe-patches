.class public final Lg1/i;
.super Lg1/l0;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/Throwable;


# direct methods
.method public constructor <init>(Ljava/lang/Throwable;)V
    .locals 1

    const-string v0, "finalException"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lg1/l0;-><init>()V

    iput-object p1, p0, Lg1/i;->a:Ljava/lang/Throwable;

    return-void
.end method

.class public abstract Lt/c;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lt/e;

.field public final b:I


# direct methods
.method public constructor <init>()V
    .locals 1

    sget-object v0, Lt/e;->k:Lt/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lt/c;->a:Lt/e;

    const/4 v0, 0x1

    iput v0, p0, Lt/c;->b:I

    return-void
.end method

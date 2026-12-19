.class public final Lh8/m2;
.super Lh8/p2;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 2
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lh8/p2;-><init>(Ljava/lang/Object;I)V

    return-void
.end method

.class public final Lh8/c2;
.super Lh8/p2;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 2
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0, v1, v0}, Lh8/p2;-><init>(Ljava/lang/Object;I)V

    return-void
.end method

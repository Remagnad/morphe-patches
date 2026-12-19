.class public final Lqk/d;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Leb/x;


# direct methods
.method public constructor <init>(Lqk/n;Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Leb/x;

    const/4 v1, 0x2

    invoke-direct {v0, p1, p2, v1}, Leb/x;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/Object;I)V

    iput-object v0, p0, Lqk/d;->a:Leb/x;

    return-void
.end method

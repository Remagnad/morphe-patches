.class public final Lp4/k;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final b:Lp4/k;

.field public static final c:Lp4/k;


# instance fields
.field public final a:I


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lp4/k;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lp4/k;-><init>(I)V

    sput-object v0, Lp4/k;->b:Lp4/k;

    new-instance v0, Lp4/k;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lp4/k;-><init>(I)V

    sput-object v0, Lp4/k;->c:Lp4/k;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lp4/k;->a:I

    return-void
.end method

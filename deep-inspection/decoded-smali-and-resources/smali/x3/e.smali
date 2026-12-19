.class public final Lx3/e;
.super Lzn/a;
.source "SourceFile"


# instance fields
.field public final A:Lx3/d;

.field public final x:Ljava/lang/Object;

.field public final y:Ljava/lang/String;

.field public final z:I


# direct methods
.method public constructor <init>(Ljava/lang/Float;ILx3/d;)V
    .locals 1

    const-string v0, "verificationMode"

    invoke-static {p2, v0}, Lcom/honeyspace/ui/common/parser/a;->u(ILjava/lang/String;)V

    invoke-direct {p0}, Lzn/a;-><init>()V

    iput-object p1, p0, Lx3/e;->x:Ljava/lang/Object;

    const-string p1, "t"

    iput-object p1, p0, Lx3/e;->y:Ljava/lang/String;

    iput p2, p0, Lx3/e;->z:I

    iput-object p3, p0, Lx3/e;->A:Lx3/d;

    return-void
.end method


# virtual methods
.method public final j()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lx3/e;->x:Ljava/lang/Object;

    return-object p0
.end method

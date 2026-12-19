.class public final Lhj/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lni/a;


# instance fields
.field public final a:Lkotlin/jvm/internal/k;

.field public final b:Lkotlin/jvm/internal/k;

.field public final c:Lkotlin/jvm/internal/k;

.field public final d:Lkotlin/jvm/internal/k;


# direct methods
.method public constructor <init>(Lhj/z;)V
    .locals 3

    const/4 v0, 0x0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    new-instance v1, Lhj/e;

    invoke-direct {v1, p1}, Lhj/e;-><init>(Lhj/z;)V

    iput-object v1, p0, Lhj/h;->a:Lkotlin/jvm/internal/k;

    .line 8
    new-instance v1, Lhj/d;

    const/4 v2, 0x1

    invoke-direct {v1, p1, v2}, Lhj/d;-><init>(Lhj/z;I)V

    iput-object v1, p0, Lhj/h;->b:Lkotlin/jvm/internal/k;

    .line 9
    new-instance v1, Lhj/g;

    invoke-direct {v1, p1, v0}, Lhj/g;-><init>(Lhj/z;I)V

    iput-object v1, p0, Lhj/h;->c:Lkotlin/jvm/internal/k;

    .line 10
    new-instance v0, Lhj/f;

    invoke-direct {v0, p1}, Lhj/f;-><init>(Lhj/z;)V

    iput-object v0, p0, Lhj/h;->d:Lkotlin/jvm/internal/k;

    return-void
.end method

.method public constructor <init>(Loj/g;Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v1, Leb/x;

    invoke-direct {v1, p1, p2, v0}, Leb/x;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/Object;I)V

    iput-object v1, p0, Lhj/h;->a:Lkotlin/jvm/internal/k;

    .line 3
    sget-object p2, Lpf/a1;->k:Lpf/a1;

    iput-object p2, p0, Lhj/h;->b:Lkotlin/jvm/internal/k;

    .line 4
    new-instance p2, Ljc/q1;

    const/16 v0, 0xe

    invoke-direct {p2, v0, p1}, Ljc/q1;-><init>(ILjava/lang/Object;)V

    iput-object p2, p0, Lhj/h;->c:Lkotlin/jvm/internal/k;

    .line 5
    sget-object p1, Lof/f1;->F:Lof/f1;

    iput-object p1, p0, Lhj/h;->d:Lkotlin/jvm/internal/k;

    return-void
.end method
